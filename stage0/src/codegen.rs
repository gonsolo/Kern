// Kern0 to LLVM IR. Every value is an i64: integers and booleans directly, floats as their
// bits, everything else as a pointer. Types are checked while generating code.
use crate::ast::*;
use std::collections::HashMap;
use std::fmt::Write;

#[derive(Debug, Clone, PartialEq)]
pub enum Type {
    Int,
    Float,
    Bool,
    Str,
    Unit,
    List(Box<Type>),
    Map(Box<Type>),
    Optional(Box<Type>),
    Struct(String),
    Enum(String),
    Unknown,
}

impl Type {
    fn name(&self) -> String {
        match self {
            Type::Int => "Int".into(),
            Type::Float => "Float".into(),
            Type::Bool => "Bool".into(),
            Type::Str => "String".into(),
            Type::Unit => "Unit".into(),
            Type::List(t) => format!("List[{}]", t.name()),
            Type::Map(t) => format!("Map[{}]", t.name()),
            Type::Optional(t) => format!("Optional[{}]", t.name()),
            Type::Struct(n) | Type::Enum(n) => n.clone(),
            Type::Unknown => "?".into(),
        }
    }
}

// Unknown (from an empty list or Optional.missing) matches anything.
fn unify(a: &Type, b: &Type) -> Option<Type> {
    match (a, b) {
        (Type::Unknown, t) | (t, Type::Unknown) => Some(t.clone()),
        (Type::List(x), Type::List(y)) => Some(Type::List(Box::new(unify(x, y)?))),
        (Type::Map(x), Type::Map(y)) => Some(Type::Map(Box::new(unify(x, y)?))),
        (Type::Optional(x), Type::Optional(y)) => Some(Type::Optional(Box::new(unify(x, y)?))),
        (x, y) if x == y => Some(x.clone()),
        _ => None,
    }
}

#[derive(Clone)]
struct Signature {
    llvm: String,
    parameters: Vec<(String, Type, Option<Expr>)>,
    result: Type,
    external: bool,
}

struct StructInfo {
    fields: Vec<(String, Type, Option<Expr>)>,
    methods: HashMap<String, Signature>,
}

struct EnumInfo {
    cases: Vec<(String, Vec<(String, Type)>)>,
}

#[derive(Clone)]
struct Local {
    ty: Type,
    slot: String,
    mutable: bool,
}

pub struct Codegen {
    structs: HashMap<String, StructInfo>,
    enums: HashMap<String, EnumInfo>,
    functions: HashMap<String, Signature>,
    constants: HashMap<String, (Type, String)>,
    strings: String,
    string_count: usize,
    functions_ir: String,
    // State of the function being generated.
    body: String,
    allocas: String,
    temp: usize,
    scopes: Vec<HashMap<String, Local>>,
    loops: Vec<(String, String)>,
    result: Type,
    terminated: bool,
    current_struct: Option<String>,
    line: usize,
}

type Result<T> = std::result::Result<T, String>;

const RUNTIME: &[(&str, &str, bool)] = &[
    // name, parameter types, returns a value
    ("kern_allocate", "i64", true),
    ("kern_panic", "i64", false),
    ("kern_string_literal", "ptr, i64", true),
    ("kern_string_concat", "i64, i64", true),
    ("kern_string_compare", "i64, i64", true),
    ("kern_string_length", "i64", true),
    ("kern_string_byte", "i64, i64", true),
    ("kern_string_slice", "i64, i64, i64", true),
    ("kern_string_from_int", "i64", true),
    ("kern_string_from_float", "i64", true),
    ("kern_string_from_bool", "i64", true),
    ("kern_character", "i64", true),
    ("kern_string_join", "i64, i64", true),
    ("kern_parse_float", "i64", true),
    ("kern_print", "i64", false),
    ("kern_print_error", "i64", false),
    ("kern_list_new", "", true),
    ("kern_list_append", "i64, i64", false),
    ("kern_list_length", "i64", true),
    ("kern_list_get", "i64, i64", true),
    ("kern_list_set", "i64, i64, i64", false),
    ("kern_list_pop", "i64", true),
    ("kern_map_new", "", true),
    ("kern_map_set", "i64, i64, i64", false),
    ("kern_map_contains", "i64, i64", true),
    ("kern_map_get", "i64, i64", true),
    ("kern_map_keys", "i64", true),
    ("kern_map_count", "i64", true),
    ("kern_read_file", "i64", true),
    ("kern_write_file", "i64, i64", true),
    ("kern_run", "i64", true),
    ("kern_exit", "i64", false),
    ("kern_float_from_int", "i64", true),
    ("kern_int_from_float", "i64", true),
];

fn runtime_returns(name: &str) -> bool {
    RUNTIME.iter().find(|r| r.0 == name).map(|r| r.2).unwrap_or(true)
}

impl Codegen {
    pub fn new() -> Codegen {
        Codegen {
            structs: HashMap::new(),
            enums: HashMap::new(),
            functions: HashMap::new(),
            constants: HashMap::new(),
            strings: String::new(),
            string_count: 0,
            functions_ir: String::new(),
            body: String::new(),
            allocas: String::new(),
            temp: 0,
            scopes: Vec::new(),
            loops: Vec::new(),
            result: Type::Unit,
            terminated: false,
            current_struct: None,
            line: 0,
        }
    }

    fn error<T>(&self, message: String) -> Result<T> {
        Err(format!("{}: {}", self.line, message))
    }

    fn resolve(&self, name: &TypeName) -> Result<Type> {
        let argument = |i: usize| -> Result<Type> {
            match name.arguments.get(i) {
                Some(t) => self.resolve(t),
                None => self.error(format!("{} needs a type argument", name.name)),
            }
        };
        Ok(match name.name.as_str() {
            "Int" => Type::Int,
            "Float" => Type::Float,
            "Bool" => Type::Bool,
            "String" => Type::Str,
            "Unit" => Type::Unit,
            "List" => Type::List(Box::new(argument(0)?)),
            "Map" => Type::Map(Box::new(argument(0)?)),
            "Optional" => Type::Optional(Box::new(argument(0)?)),
            n if self.structs.contains_key(n) => Type::Struct(n.to_string()),
            n if self.enums.contains_key(n) => Type::Enum(n.to_string()),
            n => return self.error(format!("unknown type {}", n)),
        })
    }

    pub fn generate(mut self, items: &[Item]) -> Result<String> {
        // Pass 1: names of types, so that fields may refer to any type.
        for item in items {
            match item {
                Item::Struct { name, .. } => {
                    self.structs.insert(name.clone(), StructInfo { fields: vec![], methods: HashMap::new() });
                }
                Item::Enum { name, .. } => {
                    self.enums.insert(name.clone(), EnumInfo { cases: vec![] });
                }
                _ => {}
            }
        }
        // Pass 2: fields, cases, signatures, constants.
        for item in items {
            match item {
                Item::Struct { name, fields, methods, line } => {
                    self.line = *line;
                    let mut resolved = Vec::new();
                    for field in fields {
                        resolved.push((field.name.clone(), self.resolve(&field.ty)?, field.default.clone()));
                    }
                    let mut signatures = HashMap::new();
                    for method in methods {
                        let signature = self.signature(method, &format!("{}.{}", name, method.name), Some(name), false)?;
                        signatures.insert(method.name.clone(), signature);
                    }
                    let info = self.structs.get_mut(name).unwrap();
                    info.fields = resolved;
                    info.methods = signatures;
                }
                Item::Enum { name, cases, line } => {
                    self.line = *line;
                    let mut resolved = Vec::new();
                    for case in cases {
                        let mut fields = Vec::new();
                        for field in &case.fields {
                            fields.push((field.name.clone(), self.resolve(&field.ty)?));
                        }
                        resolved.push((case.name.clone(), fields));
                    }
                    self.enums.get_mut(name).unwrap().cases = resolved;
                }
                Item::Function(function) => {
                    let signature = self.signature(function, &function.name, None, false)?;
                    self.functions.insert(function.name.clone(), signature);
                }
                Item::External(function) => {
                    let signature = self.signature(function, &function.name, None, true)?;
                    self.functions.insert(function.name.clone(), signature);
                }
                _ => {}
            }
        }
        // Pass 3: constants, initialised in order at startup.
        self.begin_function(Type::Unit);
        for item in items {
            if let Item::Constant { name, ty, value, line } = item {
                self.line = *line;
                let (operand, actual) = self.expression(value)?;
                let ty = match ty {
                    Some(t) => self.check(&self.resolve(t)?, &actual)?,
                    None => actual,
                };
                let global = format!("@\"constant.{}\"", name);
                writeln!(self.strings, "{} = internal global i64 0", global).unwrap();
                writeln!(self.body, "  store i64 {}, ptr {}", operand, global).unwrap();
                self.constants.insert(name.clone(), (ty, global));
            }
        }
        self.body.push_str("  ret void\n");
        let init = format!("define internal void @kern_initialise() {{\nentry:\n{}{}}}\n\n", self.allocas, self.body);
        self.functions_ir.push_str(&init);
        // Pass 4: function bodies.
        for item in items {
            match item {
                Item::Function(function) => {
                    let signature = self.functions[&function.name].clone();
                    self.function(function, &signature, None)?;
                }
                Item::Struct { name, methods, .. } => {
                    for method in methods {
                        let signature = self.structs[name].methods[&method.name].clone();
                        self.function(method, &signature, Some(name.clone()))?;
                    }
                }
                _ => {}
            }
        }
        let main = match self.functions.get("main") {
            Some(signature) => signature.llvm.clone(),
            None => return Err("no main function".into()),
        };
        let mut ir = String::new();
        for (name, parameters, returns) in RUNTIME {
            writeln!(ir, "declare {} @{}({})", if *returns { "i64" } else { "void" }, name, parameters).unwrap();
        }
        for signature in self.functions.values() {
            if signature.external {
                let parameters = vec!["i64"; signature.parameters.len()].join(", ");
                writeln!(ir, "declare i64 @{}({})", signature.llvm, parameters).unwrap();
            }
        }
        ir.push('\n');
        ir.push_str(&self.strings);
        ir.push('\n');
        ir.push_str(&self.functions_ir);
        writeln!(
            ir,
            "define i64 @kern_main(i64 %arguments) {{\nentry:\n  call void @kern_initialise()\n  %code = call i64 {}(i64 %arguments)\n  ret i64 %code\n}}",
            main
        )
        .unwrap();
        Ok(ir)
    }

    fn signature(&self, function: &Function, name: &str, owner: Option<&String>, external: bool) -> Result<Signature> {
        let mut parameters = Vec::new();
        for parameter in &function.parameters {
            let ty = match (&parameter.ty, owner) {
                (Some(t), _) => self.resolve(t)?,
                (None, Some(owner)) if parameter.name == "self" => Type::Struct(owner.clone()),
                _ => return self.error(format!("parameter {} needs a type", parameter.name)),
            };
            parameters.push((parameter.name.clone(), ty, parameter.default.clone()));
        }
        let result = match &function.result {
            Some(t) => self.resolve(t)?,
            None => Type::Unit,
        };
        let llvm = if external { name.to_string() } else { format!("\"k.{}\"", name) };
        Ok(Signature { llvm: if external { llvm } else { format!("@{}", llvm) }, parameters, result, external })
    }

    fn begin_function(&mut self, result: Type) {
        self.body = String::new();
        self.allocas = String::new();
        self.temp = 0;
        self.scopes = vec![HashMap::new()];
        self.loops = Vec::new();
        self.result = result;
        self.terminated = false;
    }

    fn function(&mut self, function: &Function, signature: &Signature, owner: Option<String>) -> Result<()> {
        self.line = function.line;
        self.current_struct = owner;
        self.begin_function(signature.result.clone());
        let mut parameters = Vec::new();
        for (i, (name, ty, _)) in signature.parameters.iter().enumerate() {
            parameters.push(format!("i64 %p{}", i));
            let slot = self.slot();
            writeln!(self.body, "  store i64 %p{}, ptr {}", i, slot).unwrap();
            self.scopes[0].insert(name.clone(), Local { ty: ty.clone(), slot, mutable: false });
        }
        self.block(function.body.as_ref().unwrap())?;
        if !self.terminated {
            if signature.result == Type::Unit {
                self.body.push_str("  ret i64 0\n");
            } else {
                let message = self.string_literal(&format!("{} ends without returning a value", function.name));
                writeln!(self.body, "  call void @kern_panic(i64 {})\n  unreachable", message).unwrap();
            }
        }
        writeln!(
            self.functions_ir,
            "define internal i64 {}({}) {{\nentry:\n{}{}}}\n",
            signature.llvm,
            parameters.join(", "),
            self.allocas,
            self.body
        )
        .unwrap();
        Ok(())
    }

    fn fresh(&mut self) -> String {
        self.temp += 1;
        format!("%t{}", self.temp)
    }

    fn label(&mut self, hint: &str) -> String {
        self.temp += 1;
        format!("{}.{}", hint, self.temp)
    }

    fn slot(&mut self) -> String {
        self.temp += 1;
        let slot = format!("%slot{}", self.temp);
        writeln!(self.allocas, "  {} = alloca i64", slot).unwrap();
        slot
    }

    fn emit(&mut self, instruction: String) -> String {
        let result = self.fresh();
        writeln!(self.body, "  {} = {}", result, instruction).unwrap();
        result
    }

    fn start_block(&mut self, label: &str) {
        writeln!(self.body, "{}:", label).unwrap();
        self.terminated = false;
    }

    fn branch(&mut self, label: &str) {
        if !self.terminated {
            writeln!(self.body, "  br label %{}", label).unwrap();
        }
        self.terminated = true;
    }

    fn call(&mut self, function: &str, arguments: &[String]) -> String {
        let list: Vec<String> = arguments.iter().map(|a| format!("i64 {}", a)).collect();
        if runtime_returns(function) {
            self.emit(format!("call i64 @{}({})", function, list.join(", ")))
        } else {
            writeln!(self.body, "  call void @{}({})", function, list.join(", ")).unwrap();
            "0".into()
        }
    }

    fn string_literal(&mut self, text: &str) -> String {
        let name = format!("@.string.{}", self.string_count);
        self.string_count += 1;
        let mut escaped = String::new();
        for b in text.bytes() {
            if b.is_ascii_graphic() && b != b'"' && b != b'\\' || b == b' ' {
                escaped.push(b as char);
            } else {
                write!(escaped, "\\{:02X}", b).unwrap();
            }
        }
        writeln!(self.strings, "{} = private constant [{} x i8] c\"{}\"", name, text.len(), escaped).unwrap();
        self.emit(format!("call i64 @kern_string_literal(ptr {}, i64 {})", name, text.len()))
    }

    fn check(&self, expected: &Type, actual: &Type) -> Result<Type> {
        match unify(expected, actual) {
            Some(t) => Ok(t),
            None => self.error(format!("expected {}, found {}", expected.name(), actual.name())),
        }
    }

    fn truth(&mut self, operand: &str) -> String {
        self.emit(format!("icmp ne i64 {}, 0", operand))
    }

    fn lookup(&self, name: &str) -> Option<Local> {
        self.scopes.iter().rev().find_map(|scope| scope.get(name).cloned())
    }

    fn block(&mut self, statements: &[Stmt]) -> Result<()> {
        self.scopes.push(HashMap::new());
        for statement in statements {
            if self.terminated {
                let dead = self.label("dead");
                self.start_block(&dead);
            }
            self.statement(statement)?;
        }
        self.scopes.pop();
        Ok(())
    }

    fn field_address(&mut self, object: &str, index: usize) -> String {
        let pointer = self.emit(format!("inttoptr i64 {} to ptr", object));
        self.emit(format!("getelementptr i64, ptr {}, i64 {}", pointer, index))
    }

    fn load_field(&mut self, object: &str, index: usize) -> String {
        let address = self.field_address(object, index);
        self.emit(format!("load i64, ptr {}", address))
    }

    fn store_field(&mut self, object: &str, index: usize, value: &str) {
        let address = self.field_address(object, index);
        writeln!(self.body, "  store i64 {}, ptr {}", value, address).unwrap();
    }

    fn allocate_object(&mut self, words: usize) -> String {
        self.call("kern_allocate", &[format!("{}", 8 * words.max(1))])
    }

    // Optional values: [tag, value], tag 1 when present.
    fn unwrap_or(&mut self, operand: &str, ty: &Type, otherwise: &Stmt) -> Result<(String, Type)> {
        let inner = match ty {
            Type::Optional(inner) => (**inner).clone(),
            _ => return self.error(format!("otherwise needs an Optional value, found {}", ty.name())),
        };
        let tag = self.load_field(operand, 0);
        let present = self.truth(&tag);
        let missing_label = self.label("missing");
        let present_label = self.label("present");
        writeln!(self.body, "  br i1 {}, label %{}, label %{}", present, present_label, missing_label).unwrap();
        self.start_block(&missing_label);
        self.block(std::slice::from_ref(otherwise))?;
        if !self.terminated {
            return self.error("the statement after otherwise must leave (return, break, continue)".into());
        }
        self.start_block(&present_label);
        let value = self.load_field(operand, 1);
        Ok((value, inner))
    }

    fn statement(&mut self, statement: &Stmt) -> Result<()> {
        self.line = statement.line;
        match &statement.kind {
            StmtKind::Bind { name, mutable, ty, value, otherwise } => {
                let declared = match ty {
                    Some(t) => Some(self.resolve(t)?),
                    None => None,
                };
                let (mut operand, mut actual) = self.expression(value)?;
                if let Some(otherwise) = otherwise {
                    let (inner_operand, inner_type) = self.unwrap_or(&operand, &actual, otherwise)?;
                    operand = inner_operand;
                    actual = inner_type;
                }
                if let Some(declared) = &declared {
                    actual = self.check(declared, &actual)?;
                }
                match self.lookup(name) {
                    Some(local) if !*mutable && ty.is_none() => {
                        if !local.mutable {
                            return self.error(format!("{} is not mutable", name));
                        }
                        self.check(&local.ty, &actual)?;
                        writeln!(self.body, "  store i64 {}, ptr {}", operand, local.slot).unwrap();
                    }
                    _ => {
                        if actual == Type::Unit {
                            return self.error(format!("{} would have no value", name));
                        }
                        let slot = self.slot();
                        writeln!(self.body, "  store i64 {}, ptr {}", operand, slot).unwrap();
                        let local = Local { ty: actual, slot, mutable: *mutable };
                        self.scopes.last_mut().unwrap().insert(name.clone(), local);
                    }
                }
            }
            StmtKind::Assign { target, op, value } => {
                let (operand, actual) = self.expression(value)?;
                let combine = |this: &mut Codegen, current: String, ty: &Type| -> Result<String> {
                    if *op == "=" {
                        this.check(ty, &actual)?;
                        return Ok(operand.clone());
                    }
                    let binary = &op[..1];
                    let (result, _) = this.arithmetic(binary, &current, ty, &operand, &actual)?;
                    Ok(result)
                };
                match &target.kind {
                    ExprKind::Name(name) => {
                        let local = match self.lookup(name) {
                            Some(local) => local,
                            None => return self.error(format!("unknown name {}", name)),
                        };
                        if !local.mutable {
                            return self.error(format!("{} is not mutable", name));
                        }
                        let current = self.emit(format!("load i64, ptr {}", local.slot));
                        let new = combine(self, current, &local.ty)?;
                        writeln!(self.body, "  store i64 {}, ptr {}", new, local.slot).unwrap();
                    }
                    ExprKind::Field(object, field) => {
                        let (object_operand, object_type) = self.expression(object)?;
                        let (index, field_type) = self.field_index(&object_type, field)?;
                        let current = self.load_field(&object_operand, index);
                        let new = combine(self, current, &field_type)?;
                        self.store_field(&object_operand, index, &new);
                    }
                    ExprKind::Index(container, index) => {
                        let (container_operand, container_type) = self.expression(container)?;
                        let (index_operand, index_type) = self.expression(index)?;
                        match container_type {
                            Type::List(element) => {
                                self.check(&Type::Int, &index_type)?;
                                let current = if *op == "=" {
                                    "0".to_string()
                                } else {
                                    self.call("kern_list_get", &[container_operand.clone(), index_operand.clone()])
                                };
                                let new = combine(self, current, &element)?;
                                self.call("kern_list_set", &[container_operand, index_operand, new]);
                            }
                            Type::Map(element) => {
                                self.check(&Type::Str, &index_type)?;
                                let current = if *op == "=" {
                                    "0".to_string()
                                } else {
                                    self.call("kern_map_get", &[container_operand.clone(), index_operand.clone()])
                                };
                                let new = combine(self, current, &element)?;
                                self.call("kern_map_set", &[container_operand, index_operand, new]);
                            }
                            other => return self.error(format!("cannot index {}", other.name())),
                        }
                    }
                    _ => return self.error("cannot assign to this expression".into()),
                }
            }
            StmtKind::Expr { value, otherwise } => {
                let (operand, ty) = self.expression(value)?;
                if let Some(otherwise) = otherwise {
                    self.unwrap_or(&operand, &ty, otherwise)?;
                }
            }
            StmtKind::Return(value) => {
                let operand = match value {
                    Some(value) => {
                        let (operand, ty) = self.expression(value)?;
                        let expected = self.result.clone();
                        self.check(&expected, &ty)?;
                        operand
                    }
                    None => {
                        if self.result != Type::Unit {
                            return self.error(format!("return needs a {}", self.result.name()));
                        }
                        "0".into()
                    }
                };
                writeln!(self.body, "  ret i64 {}", operand).unwrap();
                self.terminated = true;
            }
            StmtKind::If { condition, then, otherwise } => {
                let (operand, ty) = self.expression(condition)?;
                self.check(&Type::Bool, &ty)?;
                let truth = self.truth(&operand);
                let then_label = self.label("then");
                let else_label = self.label("else");
                let end_label = self.label("end");
                writeln!(self.body, "  br i1 {}, label %{}, label %{}", truth, then_label, else_label).unwrap();
                self.start_block(&then_label);
                self.block(then)?;
                let then_done = self.terminated;
                self.branch(&end_label);
                self.start_block(&else_label);
                self.block(otherwise)?;
                let else_done = self.terminated;
                self.branch(&end_label);
                self.start_block(&end_label);
                if then_done && else_done {
                    self.body.push_str("  unreachable\n");
                    self.terminated = true;
                }
            }
            StmtKind::While { condition, body } => {
                let head = self.label("while");
                let inside = self.label("body");
                let end = self.label("done");
                self.branch(&head);
                self.start_block(&head);
                let (operand, ty) = self.expression(condition)?;
                self.check(&Type::Bool, &ty)?;
                let truth = self.truth(&operand);
                writeln!(self.body, "  br i1 {}, label %{}, label %{}", truth, inside, end).unwrap();
                self.start_block(&inside);
                self.loops.push((head.clone(), end.clone()));
                self.block(body)?;
                self.loops.pop();
                self.branch(&head);
                self.start_block(&end);
            }
            StmtKind::For { name, iterable, body } => self.for_loop(name, iterable, body)?,
            StmtKind::Match { value, arms } => self.match_statement(value, arms)?,
            StmtKind::Break | StmtKind::Continue => {
                let (continue_label, break_label) = match self.loops.last() {
                    Some(labels) => labels.clone(),
                    None => return self.error("break or continue outside a loop".into()),
                };
                let target = if matches!(statement.kind, StmtKind::Break) { break_label } else { continue_label };
                self.branch(&target);
            }
            StmtKind::Pass => {}
        }
        Ok(())
    }

    fn for_loop(&mut self, name: &str, iterable: &Expr, body: &[Stmt]) -> Result<()> {
        let counter = self.slot();
        let (limit, element_type, list, inclusive) = match &iterable.kind {
            ExprKind::Range { start, end, inclusive } => {
                let (start_operand, start_type) = self.expression(start)?;
                self.check(&Type::Int, &start_type)?;
                let (end_operand, end_type) = self.expression(end)?;
                self.check(&Type::Int, &end_type)?;
                writeln!(self.body, "  store i64 {}, ptr {}", start_operand, counter).unwrap();
                (end_operand, Type::Int, None, *inclusive)
            }
            _ => {
                let (list_operand, list_type) = self.expression(iterable)?;
                let element = match list_type {
                    Type::List(element) => *element,
                    other => return self.error(format!("cannot loop over {}", other.name())),
                };
                writeln!(self.body, "  store i64 0, ptr {}", counter).unwrap();
                let length = self.call("kern_list_length", &[list_operand.clone()]);
                (length, element, Some(list_operand), false)
            }
        };
        let head = self.label("for");
        let inside = self.label("body");
        let step = self.label("step");
        let end = self.label("done");
        self.branch(&head);
        self.start_block(&head);
        let index = self.emit(format!("load i64, ptr {}", counter));
        let comparison = if inclusive { "sle" } else { "slt" };
        let more = self.emit(format!("icmp {} i64 {}, {}", comparison, index, limit));
        writeln!(self.body, "  br i1 {}, label %{}, label %{}", more, inside, end).unwrap();
        self.start_block(&inside);
        let value = match &list {
            Some(list) => self.call("kern_list_get", &[list.clone(), index.clone()]),
            None => index.clone(),
        };
        let slot = self.slot();
        writeln!(self.body, "  store i64 {}, ptr {}", value, slot).unwrap();
        self.scopes.push(HashMap::new());
        self.scopes.last_mut().unwrap().insert(name.to_string(), Local { ty: element_type, slot, mutable: false });
        self.loops.push((step.clone(), end.clone()));
        self.block(body)?;
        self.loops.pop();
        self.scopes.pop();
        self.branch(&step);
        self.start_block(&step);
        let current = self.emit(format!("load i64, ptr {}", counter));
        let next = self.emit(format!("add i64 {}, 1", current));
        writeln!(self.body, "  store i64 {}, ptr {}", next, counter).unwrap();
        self.branch(&head);
        self.start_block(&end);
        Ok(())
    }

    fn cases_of(&self, ty: &Type) -> Result<Vec<(String, Vec<(String, Type)>)>> {
        match ty {
            Type::Enum(name) => Ok(self.enums[name].cases.clone()),
            Type::Optional(inner) => Ok(vec![
                ("missing".into(), vec![]),
                ("present".into(), vec![("value".into(), (**inner).clone())]),
            ]),
            other => self.error(format!("{} has no cases", other.name())),
        }
    }

    fn match_statement(&mut self, value: &Expr, arms: &[MatchArm]) -> Result<()> {
        let (operand, ty) = self.expression(value)?;
        let end = self.label("matched");
        let by_case = matches!(ty, Type::Enum(_) | Type::Optional(_));
        let cases = if by_case { self.cases_of(&ty)? } else { vec![] };
        let tag = if by_case { Some(self.load_field(&operand, 0)) } else { None };
        let mut all_done = true;
        let mut has_default = false;
        for arm in arms {
            let body_label = self.label("case");
            let next_label = self.label("next");
            let mut bindings: Vec<(String, Type, usize)> = Vec::new();
            let mut conditions = Vec::new();
            for pattern in &arm.patterns {
                match pattern {
                    Pattern::Wildcard => {
                        has_default = true;
                        conditions.push("true".to_string());
                    }
                    Pattern::Case { name, bindings: names } if by_case => {
                        let index = match cases.iter().position(|c| &c.0 == name) {
                            Some(i) => i,
                            None => return self.error(format!("{} has no case {}", ty.name(), name)),
                        };
                        let fields = &cases[index].1;
                        if !names.is_empty() && names.len() != fields.len() {
                            return self.error(format!("case {} has {} fields", name, fields.len()));
                        }
                        if arm.patterns.len() > 1 && !names.is_empty() {
                            return self.error("cases with bindings cannot be combined".into());
                        }
                        for (i, binding) in names.iter().enumerate() {
                            bindings.push((binding.clone(), fields[i].1.clone(), i + 1));
                        }
                        let condition = self.emit(format!("icmp eq i64 {}, {}", tag.as_ref().unwrap(), index));
                        conditions.push(condition);
                    }
                    Pattern::Case { name, .. } => {
                        return self.error(format!("{} is not a case of {}", name, ty.name()));
                    }
                    Pattern::Literal(literal) => {
                        let (literal_operand, literal_type) = self.expression(literal)?;
                        let (equal, _) = self.compare("==", &operand, &ty, &literal_operand, &literal_type)?;
                        let condition = self.truth(&equal);
                        conditions.push(condition);
                    }
                }
            }
            let mut combined = conditions[0].clone();
            for condition in &conditions[1..] {
                combined = self.emit(format!("or i1 {}, {}", combined, condition));
            }
            writeln!(self.body, "  br i1 {}, label %{}, label %{}", combined, body_label, next_label).unwrap();
            self.start_block(&body_label);
            self.scopes.push(HashMap::new());
            for (name, field_type, index) in bindings {
                let field = self.load_field(&operand, index);
                let slot = self.slot();
                writeln!(self.body, "  store i64 {}, ptr {}", field, slot).unwrap();
                self.scopes.last_mut().unwrap().insert(name, Local { ty: field_type, slot, mutable: false });
            }
            self.block(&arm.body)?;
            self.scopes.pop();
            all_done &= self.terminated;
            self.branch(&end);
            self.start_block(&next_label);
        }
        let covered: Vec<&String> = arms
            .iter()
            .flat_map(|arm| arm.patterns.iter())
            .filter_map(|p| match p {
                Pattern::Case { name, .. } => Some(name),
                _ => None,
            })
            .collect();
        let exhaustive = has_default || (by_case && cases.iter().all(|c| covered.contains(&&c.0)));
        if !exhaustive && by_case {
            let missing: Vec<String> =
                cases.iter().filter(|c| !covered.contains(&&c.0)).map(|c| c.0.clone()).collect();
            return self.error(format!("match does not cover {}", missing.join(", ")));
        }
        let message = self.string_literal("no case matched");
        writeln!(self.body, "  call void @kern_panic(i64 {})\n  unreachable", message).unwrap();
        self.terminated = true;
        self.start_block(&end);
        if all_done && exhaustive {
            self.body.push_str("  unreachable\n");
            self.terminated = true;
        }
        Ok(())
    }

    fn field_index(&self, ty: &Type, field: &str) -> Result<(usize, Type)> {
        match ty {
            Type::Struct(name) => {
                let info = &self.structs[name];
                match info.fields.iter().position(|f| f.0 == field) {
                    Some(i) => Ok((i, info.fields[i].1.clone())),
                    None => self.error(format!("{} has no field {}", name, field)),
                }
            }
            other => self.error(format!("{} has no field {}", other.name(), field)),
        }
    }

    fn to_double(&mut self, operand: &str) -> String {
        self.emit(format!("bitcast i64 {} to double", operand))
    }

    fn arithmetic(&mut self, op: &str, left: &str, left_type: &Type, right: &str, right_type: &Type) -> Result<(String, Type)> {
        let ty = self.check(left_type, right_type)?;
        match (&ty, op) {
            (Type::Int, _) => {
                let instruction = match op {
                    "+" => "add",
                    "-" => "sub",
                    "*" => "mul",
                    "/" => "sdiv",
                    "%" => "srem",
                    _ => unreachable!(),
                };
                Ok((self.emit(format!("{} i64 {}, {}", instruction, left, right)), Type::Int))
            }
            (Type::Float, _) => {
                let instruction = match op {
                    "+" => "fadd",
                    "-" => "fsub",
                    "*" => "fmul",
                    "/" => "fdiv",
                    "%" => "frem",
                    _ => unreachable!(),
                };
                let a = self.to_double(left);
                let b = self.to_double(right);
                let result = self.emit(format!("{} double {}, {}", instruction, a, b));
                Ok((self.emit(format!("bitcast double {} to i64", result)), Type::Float))
            }
            (Type::Str, "+") => Ok((self.call("kern_string_concat", &[left.into(), right.into()]), Type::Str)),
            _ => self.error(format!("cannot apply {} to {}", op, ty.name())),
        }
    }

    fn compare(&mut self, op: &str, left: &str, left_type: &Type, right: &str, right_type: &Type) -> Result<(String, Type)> {
        let ty = self.check(left_type, right_type)?;
        let condition = match ty {
            Type::Int | Type::Bool => {
                let predicate = match op {
                    "==" => "eq",
                    "!=" => "ne",
                    "<" => "slt",
                    "<=" => "sle",
                    ">" => "sgt",
                    _ => "sge",
                };
                self.emit(format!("icmp {} i64 {}, {}", predicate, left, right))
            }
            Type::Float => {
                let predicate = match op {
                    "==" => "oeq",
                    "!=" => "une",
                    "<" => "olt",
                    "<=" => "ole",
                    ">" => "ogt",
                    _ => "oge",
                };
                let a = self.to_double(left);
                let b = self.to_double(right);
                self.emit(format!("fcmp {} double {}, {}", predicate, a, b))
            }
            Type::Str => {
                let order = self.call("kern_string_compare", &[left.into(), right.into()]);
                let predicate = match op {
                    "==" => "eq",
                    "!=" => "ne",
                    "<" => "slt",
                    "<=" => "sle",
                    ">" => "sgt",
                    _ => "sge",
                };
                self.emit(format!("icmp {} i64 {}, 0", predicate, order))
            }
            other => return self.error(format!("cannot compare {}", other.name())),
        };
        Ok((self.emit(format!("zext i1 {} to i64", condition)), Type::Bool))
    }

    fn expression(&mut self, expr: &Expr) -> Result<(String, Type)> {
        self.line = expr.line;
        match &expr.kind {
            ExprKind::Int(value) => Ok((value.to_string(), Type::Int)),
            ExprKind::Float(value) => Ok(((value.to_bits() as i64).to_string(), Type::Float)),
            ExprKind::Bool(value) => Ok(((*value as i64).to_string(), Type::Bool)),
            ExprKind::Str(text) => Ok((self.string_literal(text), Type::Str)),
            ExprKind::Name(name) => {
                if let Some(local) = self.lookup(name) {
                    return Ok((self.emit(format!("load i64, ptr {}", local.slot)), local.ty));
                }
                if let Some((ty, global)) = self.constants.get(name).cloned() {
                    return Ok((self.emit(format!("load i64, ptr {}", global)), ty));
                }
                self.error(format!("unknown name {}", name))
            }
            ExprKind::Field(object, field) => self.field_expression(object, field),
            ExprKind::Index(container, index) => {
                let (container_operand, container_type) = self.expression(container)?;
                let (index_operand, index_type) = self.expression(index)?;
                match container_type {
                    Type::List(element) => {
                        self.check(&Type::Int, &index_type)?;
                        Ok((self.call("kern_list_get", &[container_operand, index_operand]), *element))
                    }
                    Type::Map(element) => {
                        self.check(&Type::Str, &index_type)?;
                        Ok((self.call("kern_map_get", &[container_operand, index_operand]), *element))
                    }
                    other => self.error(format!("cannot index {}", other.name())),
                }
            }
            ExprKind::Call(callee, arguments) => self.call_expression(callee, arguments),
            ExprKind::Binary(op, left, right) => {
                if *op == "and" || *op == "or" {
                    return self.logical(op, left, right);
                }
                let (left_operand, left_type) = self.expression(left)?;
                let (right_operand, right_type) = self.expression(right)?;
                match *op {
                    "+" | "-" | "*" | "/" | "%" => self.arithmetic(op, &left_operand, &left_type, &right_operand, &right_type),
                    "=" => self.error("'=' compares only inside theorems; use '=='".into()),
                    _ => self.compare(op, &left_operand, &left_type, &right_operand, &right_type),
                }
            }
            ExprKind::Unary(op, operand) => {
                let (value, ty) = self.expression(operand)?;
                match (*op, &ty) {
                    ("-", Type::Int) => Ok((self.emit(format!("sub i64 0, {}", value)), Type::Int)),
                    ("-", Type::Float) => {
                        let d = self.to_double(&value);
                        let negated = self.emit(format!("fneg double {}", d));
                        Ok((self.emit(format!("bitcast double {} to i64", negated)), Type::Float))
                    }
                    ("not", Type::Bool) => Ok((self.emit(format!("xor i64 {}, 1", value)), Type::Bool)),
                    _ => self.error(format!("cannot apply {} to {}", op, ty.name())),
                }
            }
            ExprKind::Range { .. } => self.error("a range can only be looped over".into()),
            ExprKind::Generic(..) => self.error("a generic type must be called, as in List[Int]()".into()),
        }
    }

    fn logical(&mut self, op: &str, left: &Expr, right: &Expr) -> Result<(String, Type)> {
        let result = self.slot();
        let (left_operand, left_type) = self.expression(left)?;
        self.check(&Type::Bool, &left_type)?;
        writeln!(self.body, "  store i64 {}, ptr {}", left_operand, result).unwrap();
        let truth = self.truth(&left_operand);
        let right_label = self.label("right");
        let end = self.label("logic");
        if op == "and" {
            writeln!(self.body, "  br i1 {}, label %{}, label %{}", truth, right_label, end).unwrap();
        } else {
            writeln!(self.body, "  br i1 {}, label %{}, label %{}", truth, end, right_label).unwrap();
        }
        self.start_block(&right_label);
        let (right_operand, right_type) = self.expression(right)?;
        self.check(&Type::Bool, &right_type)?;
        writeln!(self.body, "  store i64 {}, ptr {}", right_operand, result).unwrap();
        self.branch(&end);
        self.start_block(&end);
        Ok((self.emit(format!("load i64, ptr {}", result)), Type::Bool))
    }

    fn construct_case(&mut self, ty: &Type, case: &str, arguments: &[Argument]) -> Result<(String, Type)> {
        let cases = self.cases_of(ty)?;
        let index = match cases.iter().position(|c| c.0 == case) {
            Some(i) => i,
            None => return self.error(format!("{} has no case {}", ty.name(), case)),
        };
        let fields: Vec<(String, Type, Option<Expr>)> =
            cases[index].1.iter().map(|(n, t)| (n.clone(), t.clone(), None)).collect();
        let (values, types) = self.arrange(&fields, arguments, case)?;
        let object = self.allocate_object(1 + values.len());
        self.store_field(&object, 0, &index.to_string());
        for (i, value) in values.iter().enumerate() {
            self.store_field(&object, i + 1, value);
        }
        let result = match ty {
            Type::Optional(_) if case == "present" => Type::Optional(Box::new(types[0].clone())),
            other => other.clone(),
        };
        Ok((object, result))
    }

    // Match positional, then labelled arguments to parameters; fill in defaults.
    fn arrange(&mut self, parameters: &[(String, Type, Option<Expr>)], arguments: &[Argument], what: &str) -> Result<(Vec<String>, Vec<Type>)> {
        let mut slots: Vec<Option<&Expr>> = vec![None; parameters.len()];
        let mut position = 0;
        for argument in arguments {
            let index = match &argument.label {
                Some(label) => match parameters.iter().position(|p| &p.0 == label) {
                    Some(i) => i,
                    None => return self.error(format!("{} has no parameter {}", what, label)),
                },
                None => {
                    let i = position;
                    position += 1;
                    i
                }
            };
            if index >= parameters.len() {
                return self.error(format!("too many arguments for {}", what));
            }
            if slots[index].is_some() {
                return self.error(format!("{} given twice to {}", parameters[index].0, what));
            }
            slots[index] = Some(&argument.value);
        }
        let mut values = Vec::new();
        let mut types = Vec::new();
        for (i, (name, ty, default)) in parameters.iter().enumerate() {
            let expr = match (slots[i], default) {
                (Some(e), _) => e.clone(),
                (None, Some(d)) => d.clone(),
                (None, None) => return self.error(format!("{} needs {}", what, name)),
            };
            let (operand, actual) = self.expression(&expr)?;
            let unified = self.check(ty, &actual)?;
            values.push(operand);
            types.push(unified);
        }
        Ok((values, types))
    }

    fn field_expression(&mut self, object: &Expr, field: &str) -> Result<(String, Type)> {
        if let ExprKind::Name(name) = &object.kind {
            if self.lookup(name).is_none() {
                if self.enums.contains_key(name) {
                    return self.construct_case(&Type::Enum(name.clone()), field, &[]);
                }
                if name == "Optional" && field == "missing" {
                    return self.construct_case(&Type::Optional(Box::new(Type::Unknown)), "missing", &[]);
                }
            }
        }
        let (operand, ty) = self.expression(object)?;
        match (&ty, field) {
            (Type::Str, "length") => Ok((self.call("kern_string_length", &[operand]), Type::Int)),
            (Type::List(_), "length") => Ok((self.call("kern_list_length", &[operand]), Type::Int)),
            (Type::Map(_), "count") => Ok((self.call("kern_map_count", &[operand]), Type::Int)),
            (Type::Optional(_), "is_present") => Ok((self.load_field(&operand, 0), Type::Bool)),
            _ => {
                let (index, field_type) = self.field_index(&ty, field)?;
                Ok((self.load_field(&operand, index), field_type))
            }
        }
    }

    fn call_expression(&mut self, callee: &Expr, arguments: &[Argument]) -> Result<(String, Type)> {
        match &callee.kind {
            ExprKind::Name(name) if self.lookup(name).is_none() => self.call_named(name, arguments),
            ExprKind::Generic(base, types) => {
                let name = match &base.kind {
                    ExprKind::Name(n) => n.clone(),
                    _ => return self.error("cannot call this".into()),
                };
                if !arguments.is_empty() {
                    return self.error(format!("{}[…]() takes no arguments", name));
                }
                let element = self.resolve(&types[0])?;
                match name.as_str() {
                    "List" => Ok((self.call("kern_list_new", &[]), Type::List(Box::new(element)))),
                    "Map" => Ok((self.call("kern_map_new", &[]), Type::Map(Box::new(element)))),
                    _ => self.error(format!("unknown generic {}", name)),
                }
            }
            ExprKind::Field(object, method) => {
                if let ExprKind::Name(name) = &object.kind {
                    if self.lookup(name).is_none() {
                        if self.enums.contains_key(name) {
                            return self.construct_case(&Type::Enum(name.clone()), method, arguments);
                        }
                        if name == "Optional" {
                            return self.construct_case(&Type::Optional(Box::new(Type::Unknown)), method, arguments);
                        }
                    }
                }
                self.method_call(object, method, arguments)
            }
            _ => self.error("cannot call this expression".into()),
        }
    }

    fn values(&mut self, arguments: &[Argument]) -> Result<Vec<(String, Type)>> {
        arguments.iter().map(|a| self.expression(&a.value)).collect()
    }

    fn expect_arguments(&self, name: &str, arguments: &[Argument], count: usize) -> Result<()> {
        if arguments.len() != count {
            return self.error(format!("{} takes {} arguments", name, count));
        }
        Ok(())
    }

    fn call_named(&mut self, name: &str, arguments: &[Argument]) -> Result<(String, Type)> {
        if let Some(signature) = self.functions.get(name).cloned() {
            let (values, _) = self.arrange(&signature.parameters, arguments, name)?;
            let list: Vec<String> = values.iter().map(|v| format!("i64 {}", v)).collect();
            let result = self.emit(format!("call i64 {}({})", signature.llvm, list.join(", ")));
            return Ok((result, signature.result.clone()));
        }
        if self.structs.contains_key(name) {
            let fields = self.structs[name].fields.clone();
            let (values, _) = self.arrange(&fields, arguments, name)?;
            let object = self.allocate_object(values.len());
            for (i, value) in values.iter().enumerate() {
                self.store_field(&object, i, value);
            }
            return Ok((object, Type::Struct(name.to_string())));
        }
        let simple: &[(&str, &[Type], Type, &str)] = &[
            ("print", &[Type::Str], Type::Unit, "kern_print"),
            ("print_error", &[Type::Str], Type::Unit, "kern_print_error"),
            ("character", &[Type::Int], Type::Str, "kern_character"),
            ("write_file", &[Type::Str, Type::Str], Type::Bool, "kern_write_file"),
            ("run", &[Type::Str], Type::Int, "kern_run"),
            ("exit", &[Type::Int], Type::Unit, "kern_exit"),
            ("panic", &[Type::Str], Type::Unit, "kern_panic"),
            ("float", &[Type::Int], Type::Float, "kern_float_from_int"),
            ("int", &[Type::Float], Type::Int, "kern_int_from_float"),
            ("join", &[Type::List(Box::new(Type::Str)), Type::Str], Type::Str, "kern_string_join"),
            ("parse_float", &[Type::Str], Type::Float, "kern_parse_float"),
        ];
        if let Some((_, parameters, result, runtime)) = simple.iter().find(|s| s.0 == name) {
            self.expect_arguments(name, arguments, parameters.len())?;
            let mut operands = Vec::new();
            for (argument, parameter) in arguments.iter().zip(parameters.iter()) {
                let (operand, ty) = self.expression(&argument.value)?;
                self.check(parameter, &ty)?;
                operands.push(operand);
            }
            return Ok((self.call(runtime, &operands), result.clone()));
        }
        match name {
            "string" => {
                self.expect_arguments(name, arguments, 1)?;
                let (operand, ty) = self.expression(&arguments[0].value)?;
                let runtime = match ty {
                    Type::Int => "kern_string_from_int",
                    Type::Float => "kern_string_from_float",
                    Type::Bool => "kern_string_from_bool",
                    Type::Str => return Ok((operand, Type::Str)),
                    other => return self.error(format!("cannot make a string from {}", other.name())),
                };
                Ok((self.call(runtime, &[operand]), Type::Str))
            }
            "bits" => {
                self.expect_arguments(name, arguments, 1)?;
                let (operand, ty) = self.expression(&arguments[0].value)?;
                self.check(&Type::Float, &ty)?;
                Ok((operand, Type::Int))
            }
            "read_file" => {
                self.expect_arguments(name, arguments, 1)?;
                let (path, ty) = self.expression(&arguments[0].value)?;
                self.check(&Type::Str, &ty)?;
                let text = self.call("kern_read_file", &[path]);
                let found = self.emit(format!("icmp ne i64 {}, 0", text));
                let tag = self.emit(format!("zext i1 {} to i64", found));
                let object = self.allocate_object(2);
                self.store_field(&object, 0, &tag);
                self.store_field(&object, 1, &text);
                Ok((object, Type::Optional(Box::new(Type::Str))))
            }
            "List" => {
                let list = self.call("kern_list_new", &[]);
                let mut element = Type::Unknown;
                for (operand, ty) in self.values(arguments)? {
                    element = self.check(&element, &ty)?;
                    self.call("kern_list_append", &[list.clone(), operand]);
                }
                Ok((list, Type::List(Box::new(element))))
            }
            _ => self.error(format!("unknown function {}", name)),
        }
    }

    fn method_call(&mut self, object: &Expr, method: &str, arguments: &[Argument]) -> Result<(String, Type)> {
        let (operand, ty) = self.expression(object)?;
        if let Type::Struct(name) = &ty {
            let signature = match self.structs[name].methods.get(method) {
                Some(s) => s.clone(),
                None => return self.error(format!("{} has no method {}", name, method)),
            };
            let (mut values, _) = self.arrange(&signature.parameters[1..], arguments, method)?;
            values.insert(0, operand);
            let list: Vec<String> = values.iter().map(|v| format!("i64 {}", v)).collect();
            let result = self.emit(format!("call i64 {}({})", signature.llvm, list.join(", ")));
            return Ok((result, signature.result.clone()));
        }
        let values = self.values(arguments)?;
        let mut operands = vec![operand];
        let mut types = Vec::new();
        for (o, t) in values {
            operands.push(o);
            types.push(t);
        }
        let arity = |this: &Codegen, n: usize| -> Result<()> {
            if types.len() != n {
                return this.error(format!("{} takes {} arguments", method, n));
            }
            Ok(())
        };
        match (&ty, method) {
            (Type::Str, "byte") => {
                arity(self, 1)?;
                self.check(&Type::Int, &types[0])?;
                Ok((self.call("kern_string_byte", &operands), Type::Int))
            }
            (Type::Str, "slice") => {
                arity(self, 2)?;
                self.check(&Type::Int, &types[0])?;
                self.check(&Type::Int, &types[1])?;
                Ok((self.call("kern_string_slice", &operands), Type::Str))
            }
            (Type::List(element), "append") => {
                arity(self, 1)?;
                self.check(element, &types[0])?;
                self.call("kern_list_append", &operands);
                Ok(("0".into(), Type::Unit))
            }
            (Type::List(element), "pop") => {
                arity(self, 0)?;
                Ok((self.call("kern_list_pop", &operands), (**element).clone()))
            }
            (Type::Map(_), "contains") => {
                arity(self, 1)?;
                self.check(&Type::Str, &types[0])?;
                Ok((self.call("kern_map_contains", &operands), Type::Bool))
            }
            (Type::Map(_), "keys") => {
                arity(self, 0)?;
                Ok((self.call("kern_map_keys", &operands), Type::List(Box::new(Type::Str))))
            }
            _ => self.error(format!("{} has no method {}", ty.name(), method)),
        }
    }
}
