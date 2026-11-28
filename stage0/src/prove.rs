// Theorems to Lean 4. Only pure functions over Int and Bool are translated; Int is read as the
// mathematical integers, so "no overflow" is an assumption (docs/book/kern0.md).
use crate::ast::*;
use std::collections::{HashMap, HashSet};
use std::fmt::Write;

type Result<T> = std::result::Result<T, String>;

pub const LEAN_TOOLCHAIN: &str = "leanprover/lean4:v4.34.1";

struct Translator<'a> {
    functions: HashMap<&'a str, &'a Function>,
}

fn lean_type(ty: &Option<TypeName>) -> Result<&'static str> {
    match ty.as_ref().map(|t| t.name.as_str()) {
        Some("Int") => Ok("Int"),
        Some("Bool") => Ok("Bool"),
        Some(other) => Err(format!("proofs support Int and Bool, not {}", other)),
        None => Err("missing type".into()),
    }
}

impl<'a> Translator<'a> {
    fn expression(&self, expr: &Expr, used: &mut Vec<String>) -> Result<String> {
        Ok(match &expr.kind {
            ExprKind::Int(v) => {
                if *v < 0 { format!("({})", v) } else { v.to_string() }
            }
            ExprKind::Bool(b) => b.to_string(),
            ExprKind::Name(n) => n.clone(),
            ExprKind::Unary("-", e) => format!("(-{})", self.expression(e, used)?),
            ExprKind::Unary("not", e) => format!("(!{})", self.expression(e, used)?),
            ExprKind::Binary(op, l, r) => {
                let a = self.expression(l, used)?;
                let b = self.expression(r, used)?;
                match *op {
                    "+" | "-" | "*" => format!("({} {} {})", a, op, b),
                    "/" => format!("(Int.tdiv {} {})", a, b),
                    "%" => format!("(Int.tmod {} {})", a, b),
                    "==" => format!("({} == {})", a, b),
                    "!=" => format!("({} != {})", a, b),
                    "<" | "<=" | ">" | ">=" => format!("(decide ({} {} {}))", a, op, b),
                    "and" => format!("({} && {})", a, b),
                    "or" => format!("({} || {})", a, b),
                    "=" => format!("({} = {})", a, b),
                    other => return Err(format!("{} is not supported in proofs", other)),
                }
            }
            ExprKind::Call(callee, arguments) => {
                let name = match &callee.kind {
                    ExprKind::Name(n) => n,
                    _ => return Err("only plain function calls are supported in proofs".into()),
                };
                let function = self.functions.get(name.as_str()).ok_or(format!("unknown function {}", name))?;
                if !used.contains(name) {
                    used.push(name.clone());
                }
                let mut ordered: Vec<Option<String>> = vec![None; function.parameters.len()];
                for (i, argument) in arguments.iter().enumerate() {
                    let index = match &argument.label {
                        Some(label) => function.parameters.iter().position(|p| &p.name == label)
                            .ok_or(format!("{} has no parameter {}", name, label))?,
                        None => i,
                    };
                    ordered[index] = Some(self.expression(&argument.value, used)?);
                }
                let mut parts = vec![name.clone()];
                for (i, value) in ordered.into_iter().enumerate() {
                    match (value, &function.parameters[i].default) {
                        (Some(v), _) => parts.push(v),
                        (None, Some(d)) => parts.push(self.expression(d, used)?),
                        (None, None) => return Err(format!("{} needs {}", name, function.parameters[i].name)),
                    }
                }
                format!("({})", parts.join(" "))
            }
            _ => return Err("this expression is not supported in proofs".into()),
        })
    }

    // A body becomes nested `let` and `if` expressions.
    fn body(&self, statements: &[Stmt], used: &mut Vec<String>) -> Result<String> {
        let (first, rest) = match statements.split_first() {
            Some(split) => split,
            None => return Err("a function in a proof must return a value on every path".into()),
        };
        match &first.kind {
            StmtKind::Return(Some(e)) => self.expression(e, used),
            StmtKind::Bind { name, mutable: false, value, otherwise: None, .. } => {
                let value = self.expression(value, used)?;
                Ok(format!("(let {} := {}; {})", name, value, self.body(rest, used)?))
            }
            StmtKind::If { condition, then, otherwise } => {
                let condition = self.expression(condition, used)?;
                let then = self.body(&[then.as_slice(), rest].concat(), used)?;
                let otherwise = self.body(&[otherwise.as_slice(), rest].concat(), used)?;
                Ok(format!("(if {} then {} else {})", condition, then, otherwise))
            }
            StmtKind::Pass => self.body(rest, used),
            _ => Err(format!("line {}: only bindings, if and return are supported in proofs", first.line)),
        }
    }

    fn function(&self, function: &Function, used: &mut Vec<String>) -> Result<String> {
        let mut header = format!("def {}", function.name);
        for parameter in &function.parameters {
            write!(header, " ({} : {})", parameter.name, lean_type(&parameter.ty)?).unwrap();
        }
        let result = lean_type(&function.result)?;
        let body = self.body(function.body.as_ref().unwrap(), used)?;
        if used.contains(&function.name) {
            return Err(format!("{} is recursive; recursion in proofs needs a decreasing measure", function.name));
        }
        Ok(format!("{} : {} :=\n  {}\n", header, result, body))
    }
}

fn proposition(expr: &Expr, translator: &Translator, used: &mut Vec<String>) -> Result<String> {
    let text = translator.expression(expr, used)?;
    match &expr.kind {
        ExprKind::Binary("=", ..) => Ok(text),
        _ => Ok(format!("({} = true)", text)),
    }
}

// Returns the Lean source and the names of the theorems in it.
pub fn translate(items: &[Item]) -> Result<(String, Vec<String>)> {
    let mut functions = HashMap::new();
    for item in items {
        if let Item::Function(f) = item {
            functions.insert(f.name.as_str(), f);
        }
    }
    let translator = Translator { functions };
    let mut definitions: Vec<String> = Vec::new();
    let mut defined: HashSet<String> = HashSet::new();
    let mut theorems = String::new();
    let mut names = Vec::new();
    for item in items {
        let theorem = match item {
            Item::Theorem(t) => t,
            _ => continue,
        };
        let mut used = Vec::new();
        let mut binders = String::new();
        for (name, ty) in &theorem.variables {
            write!(binders, " ({} : {})", name, lean_type(&Some(ty.clone()))?).unwrap();
        }
        let mut statement = proposition(&theorem.claim, &translator, &mut used)?;
        if let Some(assumption) = &theorem.assumption {
            statement = format!("{} → {}", proposition(assumption, &translator, &mut used)?, statement);
        }
        // Translate every function the theorem uses, dependencies first.
        let mut order: Vec<String> = Vec::new();
        let mut index = 0;
        while index < used.len() {
            let name = used[index].clone();
            let mut inner = Vec::new();
            let text = translator.function(translator.functions[name.as_str()], &mut inner)
                .map_err(|e| format!("theorem {}: {}", theorem.name, e))?;
            for dependency in inner {
                if !used.contains(&dependency) {
                    used.push(dependency);
                }
            }
            if !defined.contains(&name) {
                order.push(text);
                defined.insert(name);
            }
            index += 1;
        }
        order.reverse();
        definitions.extend(order);
        let unfold = used.join(", ");
        // Unfold the definitions, normalise the Bool encodings, split every `if`, then omega.
        let tactic = match &theorem.proof {
            Proof::Automation => format!(
                "intros\n  simp only [{u}] at *\n  first\n    | omega\n    | decide\n    | (simp at *; done)\n    | (simp at *; omega)\n    | (simp at *; (repeat' split) <;> (try simp at *) <;> omega)",
                u = unfold
            ),
            Proof::Steps(_) => return Err(format!("theorem {}: equation chains are not supported yet", theorem.name)),
        };
        let quantified = if binders.is_empty() { statement } else { format!("∀{}, {}", binders, statement) };
        writeln!(theorems, "theorem {} : {} := by\n  {}\n", theorem.name, quantified, tactic).unwrap();
        names.push(theorem.name.clone());
    }
    Ok((format!("{}\n{}", definitions.join("\n"), theorems), names))
}
