#[derive(Debug, Clone, PartialEq)]
pub struct TypeName {
    pub name: String,
    pub arguments: Vec<TypeName>,
}

#[derive(Debug, Clone)]
pub struct Parameter {
    pub name: String,
    pub ty: Option<TypeName>,
    pub mutable: bool,
    pub default: Option<Expr>,
}

#[derive(Debug, Clone)]
pub struct Function {
    pub name: String,
    pub parameters: Vec<Parameter>,
    pub result: Option<TypeName>,
    pub body: Option<Vec<Stmt>>,
    pub line: usize,
}

#[derive(Debug, Clone)]
pub struct Field {
    pub name: String,
    pub ty: TypeName,
    pub mutable: bool,
    pub default: Option<Expr>,
}

#[derive(Debug, Clone)]
pub struct Case {
    pub name: String,
    pub fields: Vec<Field>,
}

#[derive(Debug, Clone)]
pub enum Item {
    Import { module: Vec<String>, names: Vec<String> },
    Struct { name: String, fields: Vec<Field>, methods: Vec<Function>, line: usize },
    Enum { name: String, cases: Vec<Case>, line: usize },
    Function(Function),
    External(Function),
    Constant { name: String, ty: Option<TypeName>, value: Expr, line: usize },
    Theorem(Theorem),
}

#[derive(Debug, Clone)]
pub struct Theorem {
    pub name: String,
    pub variables: Vec<(String, TypeName)>,
    pub assumption: Option<Expr>,
    pub claim: Expr,
    pub proof: Proof,
    pub line: usize,
}

#[derive(Debug, Clone)]
pub enum Proof {
    Automation,
    Steps(Vec<Expr>),
}

#[derive(Debug, Clone)]
pub enum Pattern {
    Wildcard,
    Case { name: String, bindings: Vec<String> },
    Literal(Expr),
}

#[derive(Debug, Clone)]
pub struct MatchArm {
    pub patterns: Vec<Pattern>,
    pub body: Vec<Stmt>,
}

#[derive(Debug, Clone)]
pub enum StmtKind {
    Bind { name: String, mutable: bool, ty: Option<TypeName>, value: Expr, otherwise: Option<Box<Stmt>> },
    Assign { target: Expr, op: &'static str, value: Expr },
    Expr { value: Expr, otherwise: Option<Box<Stmt>> },
    Return(Option<Expr>),
    If { condition: Expr, then: Vec<Stmt>, otherwise: Vec<Stmt> },
    While { condition: Expr, body: Vec<Stmt> },
    For { name: String, iterable: Expr, body: Vec<Stmt> },
    Match { value: Expr, arms: Vec<MatchArm> },
    Break,
    Continue,
    Pass,
}

#[derive(Debug, Clone)]
pub struct Stmt {
    pub kind: StmtKind,
    pub line: usize,
}

#[derive(Debug, Clone)]
pub struct Argument {
    pub label: Option<String>,
    pub value: Expr,
}

#[derive(Debug, Clone)]
pub enum ExprKind {
    Int(i64),
    Float(f64),
    Str(String),
    Bool(bool),
    Name(String),
    Field(Box<Expr>, String),
    Index(Box<Expr>, Box<Expr>),
    Call(Box<Expr>, Vec<Argument>),
    Binary(&'static str, Box<Expr>, Box<Expr>),
    Unary(&'static str, Box<Expr>),
    Range { start: Box<Expr>, end: Box<Expr>, inclusive: bool },
    Generic(Box<Expr>, Vec<TypeName>),
}

#[derive(Debug, Clone)]
pub struct Expr {
    pub kind: ExprKind,
    pub line: usize,
}
