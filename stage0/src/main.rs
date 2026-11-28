mod ast;
mod lexer;
mod parser;

use std::process::ExitCode;

fn main() -> ExitCode {
    let arguments: Vec<String> = std::env::args().skip(1).collect();
    if arguments.len() < 2 || arguments[0] != "parse" {
        eprintln!("usage: kern0 parse FILE…");
        return ExitCode::from(2);
    }
    let mut failed = false;
    for path in &arguments[1..] {
        let source = match std::fs::read_to_string(path) {
            Ok(source) => source,
            Err(error) => {
                eprintln!("{}: {}", path, error);
                failed = true;
                continue;
            }
        };
        let result = lexer::tokenize(&source)
            .map_err(|e| e.to_string())
            .and_then(|tokens| parser::Parser::new(tokens).parse_file());
        match result {
            Ok(items) => println!("{}: {} items", path, items.len()),
            Err(message) => {
                eprintln!("{}:{}", path, message);
                failed = true;
            }
        }
    }
    if failed { ExitCode::FAILURE } else { ExitCode::SUCCESS }
}
