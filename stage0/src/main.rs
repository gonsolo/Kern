#![allow(dead_code)]
mod ast;
mod codegen;
mod lexer;
mod parser;
mod prove;

use std::collections::HashSet;
use std::path::{Path, PathBuf};
use std::process::{Command, ExitCode};

fn parse_file(path: &Path) -> Result<Vec<ast::Item>, String> {
    let source = std::fs::read_to_string(path).map_err(|e| format!("{}: {}", path.display(), e))?;
    let tokens = lexer::tokenize(&source).map_err(|e| format!("{}:{}", path.display(), e))?;
    parser::Parser::new(tokens).parse_file().map_err(|e| format!("{}:{}", path.display(), e))
}

// Loads the main file and every module it imports; `from a.b import x` reads ROOT/a/b.kern.
fn load_program(main: &Path, root: &Path) -> Result<Vec<ast::Item>, String> {
    let mut items = Vec::new();
    let mut seen = HashSet::new();
    let mut pending = vec![main.to_path_buf()];
    while let Some(path) = pending.pop() {
        let canonical = path.canonicalize().map_err(|e| format!("{}: {}", path.display(), e))?;
        if !seen.insert(canonical) {
            continue;
        }
        for item in parse_file(&path)? {
            match item {
                ast::Item::Import { module, .. } => {
                    let mut file: PathBuf = root.to_path_buf();
                    for part in &module {
                        file.push(part);
                    }
                    file.set_extension("kern");
                    pending.push(file);
                }
                other => items.push(other),
            }
        }
    }
    Ok(items)
}

fn build(main: &Path, root: &Path, output: &Path) -> Result<(), String> {
    let items = load_program(main, root)?;
    let ir = codegen::Codegen::new().generate(&items).map_err(|e| format!("{}:{}", main.display(), e))?;
    let ir_path = output.with_extension("ll");
    std::fs::write(&ir_path, ir).map_err(|e| e.to_string())?;
    let runtime = Path::new(env!("CARGO_MANIFEST_DIR")).join("../runtime/runtime.c");
    let status = Command::new("clang")
        .args(["-O1", "-w", "-o"])
        .arg(output)
        .arg(&ir_path)
        .arg(&runtime)
        .status()
        .map_err(|e| format!("clang: {}", e))?;
    if !status.success() {
        return Err(format!("clang failed on {}", ir_path.display()));
    }
    Ok(())
}

// Translates the theorems of FILE to Lean and has Lean's kernel check them.
fn prove(main: &Path, root: &Path) -> Result<(), String> {
    let items = load_program(main, root)?;
    let (lean, names) = prove::translate(&items).map_err(|e| format!("{}: {}", main.display(), e))?;
    if names.is_empty() {
        println!("{}: no theorems", main.display());
        return Ok(());
    }
    let lean_path = std::env::temp_dir().join(format!("kern-proof-{}.lean", std::process::id()));
    std::fs::write(&lean_path, &lean).map_err(|e| e.to_string())?;
    let output = Command::new("lean")
        .arg(format!("+{}", prove::LEAN_TOOLCHAIN))
        .arg(&lean_path)
        .output()
        .map_err(|e| format!("lean: {}", e))?;
    let _ = std::fs::remove_file(&lean_path);
    if output.status.success() {
        for name in &names {
            println!("proved {}", name);
        }
        Ok(())
    } else {
        Err(format!("{}: Lean rejected a proof:\n{}{}\n--- generated Lean ---\n{}",
            main.display(), String::from_utf8_lossy(&output.stdout), String::from_utf8_lossy(&output.stderr), lean))
    }
}

fn main() -> ExitCode {
    let arguments: Vec<String> = std::env::args().skip(1).collect();
    let usage = "usage: kern0 parse FILE… | kern0 build FILE [-o OUTPUT] [--root DIRECTORY] | kern0 prove FILE";
    let result = match arguments.first().map(String::as_str) {
        Some("parse") if arguments.len() > 1 => {
            let mut result = Ok(());
            for path in &arguments[1..] {
                match parse_file(Path::new(path)) {
                    Ok(items) => println!("{}: {} items", path, items.len()),
                    Err(e) => result = Err(e),
                }
            }
            result
        }
        Some("build") if arguments.len() > 1 => {
            let main = PathBuf::from(&arguments[1]);
            let mut output = main.with_extension("");
            let mut root = main.parent().map(Path::to_path_buf).unwrap_or_default();
            let mut i = 2;
            while i + 1 < arguments.len() {
                match arguments[i].as_str() {
                    "-o" => output = PathBuf::from(&arguments[i + 1]),
                    "--root" => root = PathBuf::from(&arguments[i + 1]),
                    _ => {}
                }
                i += 2;
            }
            build(&main, &root, &output)
        }
        Some("prove") if arguments.len() > 1 => {
            let main = PathBuf::from(&arguments[1]);
            let root = main.parent().map(Path::to_path_buf).unwrap_or_default();
            prove(&main, &root)
        }
        _ => Err(usage.to_string()),
    };
    match result {
        Ok(()) => ExitCode::SUCCESS,
        Err(message) => {
            eprintln!("{}", message);
            ExitCode::FAILURE
        }
    }
}
