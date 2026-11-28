use crate::ast::*;
use crate::lexer::{Tok, Token};

pub struct Parser {
    tokens: Vec<Token>,
    position: usize,
}

pub type Result<T> = std::result::Result<T, String>;

impl Parser {
    pub fn new(tokens: Vec<Token>) -> Parser {
        Parser { tokens, position: 0 }
    }

    fn peek(&self) -> &Tok {
        &self.tokens[self.position].tok
    }

    fn peek_at(&self, offset: usize) -> &Tok {
        let index = (self.position + offset).min(self.tokens.len() - 1);
        &self.tokens[index].tok
    }

    fn line(&self) -> usize {
        self.tokens[self.position].line
    }

    fn advance(&mut self) -> Tok {
        let tok = self.tokens[self.position].tok.clone();
        if self.position < self.tokens.len() - 1 {
            self.position += 1;
        }
        tok
    }

    fn error<T>(&self, message: &str) -> Result<T> {
        let token = &self.tokens[self.position];
        Err(format!("{}:{}: {} (found {:?})", token.line, token.column, message, token.tok))
    }

    fn is_op(&self, op: &str) -> bool {
        matches!(self.peek(), Tok::Op(o) if *o == op)
    }

    fn is_keyword(&self, keyword: &str) -> bool {
        matches!(self.peek(), Tok::Keyword(k) if *k == keyword)
    }

    fn accept_op(&mut self, op: &str) -> bool {
        if self.is_op(op) {
            self.advance();
            true
        } else {
            false
        }
    }

    fn accept_keyword(&mut self, keyword: &str) -> bool {
        if self.is_keyword(keyword) {
            self.advance();
            true
        } else {
            false
        }
    }

    fn expect_op(&mut self, op: &str) -> Result<()> {
        if self.accept_op(op) {
            Ok(())
        } else {
            self.error(&format!("expected '{}'", op))
        }
    }

    fn expect_keyword(&mut self, keyword: &str) -> Result<()> {
        if self.accept_keyword(keyword) {
            Ok(())
        } else {
            self.error(&format!("expected '{}'", keyword))
        }
    }

    fn expect_ident(&mut self) -> Result<String> {
        match self.peek().clone() {
            Tok::Ident(name) => {
                self.advance();
                Ok(name)
            }
            _ => self.error("expected a name"),
        }
    }

    fn expect_newline(&mut self) -> Result<()> {
        match self.peek() {
            Tok::Newline => {
                self.advance();
                Ok(())
            }
            Tok::Dedent | Tok::End => Ok(()),
            _ => self.error("expected the end of the line"),
        }
    }

    fn skip_newlines(&mut self) {
        while matches!(self.peek(), Tok::Newline) {
            self.advance();
        }
    }

    pub fn parse_file(&mut self) -> Result<Vec<Item>> {
        let mut items = Vec::new();
        self.skip_newlines();
        while !matches!(self.peek(), Tok::End) {
            items.push(self.parse_item()?);
            self.skip_newlines();
        }
        Ok(items)
    }

    fn parse_dotted(&mut self) -> Result<Vec<String>> {
        let mut parts = vec![self.expect_ident()?];
        while self.accept_op(".") {
            parts.push(self.expect_ident()?);
        }
        Ok(parts)
    }

    fn parse_item(&mut self) -> Result<Item> {
        let line = self.line();
        if self.accept_keyword("from") {
            let module = self.parse_dotted()?;
            self.expect_keyword("import")?;
            let mut names = vec![self.expect_ident()?];
            while self.accept_op(",") {
                names.push(self.expect_ident()?);
            }
            self.expect_newline()?;
            return Ok(Item::Import { module, names });
        }
        if self.accept_keyword("import") {
            let module = self.parse_dotted()?;
            self.expect_newline()?;
            return Ok(Item::Import { module, names: vec![] });
        }
        if self.is_keyword("struct") {
            return self.parse_struct();
        }
        if self.is_keyword("enum") {
            return self.parse_enum();
        }
        if self.accept_keyword("external") {
            let function = self.parse_function_header()?;
            self.expect_newline()?;
            return Ok(Item::External(function));
        }
        if self.is_keyword("function") {
            return Ok(Item::Function(self.parse_function()?));
        }
        if self.is_keyword("theorem") {
            return self.parse_theorem();
        }
        let name = self.expect_ident()?;
        let ty = if self.accept_op(":") { Some(self.parse_type()?) } else { None };
        self.expect_op("=")?;
        let value = self.parse_expr()?;
        self.expect_newline()?;
        Ok(Item::Constant { name, ty, value, line })
    }

    // theorem name:
    //     for all x: T, y: U with assumption:
    //         claim
    // proof by automation      (or proof: followed by an indented chain of steps)
    fn parse_theorem(&mut self) -> Result<Item> {
        let line = self.line();
        self.expect_keyword("theorem")?;
        let name = self.expect_ident()?;
        self.expect_op(":")?;
        self.expect_newline()?;
        if !matches!(self.advance(), Tok::Indent) {
            return self.error("expected an indented statement");
        }
        let mut variables = Vec::new();
        let mut assumption = None;
        let mut nested = false;
        if self.accept_keyword("for") {
            if self.expect_ident()? != "all" {
                return self.error("expected 'for all'");
            }
            loop {
                let variable = self.expect_ident()?;
                self.expect_op(":")?;
                variables.push((variable, self.parse_type()?));
                if !self.accept_op(",") {
                    break;
                }
            }
            if self.accept_keyword("with") {
                assumption = Some(self.parse_expr()?);
            }
            self.expect_op(":")?;
            self.expect_newline()?;
            if !matches!(self.advance(), Tok::Indent) {
                return self.error("expected an indented claim");
            }
            nested = true;
        }
        let claim = self.parse_claim()?;
        self.expect_newline()?;
        for _ in 0..(if nested { 2 } else { 1 }) {
            if !matches!(self.advance(), Tok::Dedent) {
                return self.error("expected the end of the theorem statement");
            }
        }
        self.skip_newlines();
        self.expect_keyword("proof")?;
        let proof = if self.accept_op(":") {
            let mut steps = Vec::new();
            self.expect_newline()?;
            if !matches!(self.advance(), Tok::Indent) {
                return self.error("expected indented proof steps");
            }
            loop {
                self.skip_newlines();
                if matches!(self.peek(), Tok::Dedent | Tok::End) {
                    self.advance();
                    break;
                }
                steps.push(self.parse_claim()?);
                self.expect_newline()?;
            }
            Proof::Steps(steps)
        } else {
            if self.expect_ident()? != "by" || self.expect_ident()? != "automation" {
                return self.error("expected 'proof by automation' or 'proof:'");
            }
            self.expect_newline()?;
            Proof::Automation
        };
        Ok(Item::Theorem(Theorem { name, variables, assumption, claim, proof, line }))
    }

    // Inside theorems '=' is mathematical equality.
    fn parse_claim(&mut self) -> Result<Expr> {
        let left = self.parse_expr()?;
        if self.is_op("=") {
            let line = self.line();
            self.advance();
            let right = self.parse_expr()?;
            return Ok(Expr { kind: ExprKind::Binary("=", Box::new(left), Box::new(right)), line });
        }
        Ok(left)
    }

    fn parse_type(&mut self) -> Result<TypeName> {
        let name = self.parse_dotted()?.join(".");
        let mut arguments = Vec::new();
        if self.accept_op("[") {
            loop {
                arguments.push(self.parse_type()?);
                if !self.accept_op(",") {
                    break;
                }
            }
            self.expect_op("]")?;
        }
        Ok(TypeName { name, arguments })
    }

    fn parse_field(&mut self) -> Result<Field> {
        let mutable = self.accept_keyword("mutable");
        let name = self.expect_ident()?;
        self.expect_op(":")?;
        let ty = self.parse_type()?;
        let default = if self.accept_op("=") { Some(self.parse_expr()?) } else { None };
        Ok(Field { name, ty, mutable, default })
    }

    fn parse_struct(&mut self) -> Result<Item> {
        let line = self.line();
        self.expect_keyword("struct")?;
        let name = self.expect_ident()?;
        self.expect_op(":")?;
        self.expect_newline()?;
        if !matches!(self.advance(), Tok::Indent) {
            return self.error("expected an indented struct body");
        }
        let mut fields = Vec::new();
        let mut methods = Vec::new();
        loop {
            self.skip_newlines();
            if matches!(self.peek(), Tok::Dedent | Tok::End) {
                self.advance();
                break;
            }
            if self.is_keyword("function") {
                methods.push(self.parse_function()?);
            } else if self.accept_keyword("pass") {
                self.expect_newline()?;
            } else {
                fields.push(self.parse_field()?);
                self.expect_newline()?;
            }
        }
        Ok(Item::Struct { name, fields, methods, line })
    }

    fn parse_enum(&mut self) -> Result<Item> {
        let line = self.line();
        self.expect_keyword("enum")?;
        let name = self.expect_ident()?;
        self.expect_op(":")?;
        self.expect_newline()?;
        if !matches!(self.advance(), Tok::Indent) {
            return self.error("expected an indented enum body");
        }
        let mut cases = Vec::new();
        loop {
            self.skip_newlines();
            if matches!(self.peek(), Tok::Dedent | Tok::End) {
                self.advance();
                break;
            }
            self.expect_keyword("case")?;
            loop {
                let case_name = self.expect_ident()?;
                let mut fields = Vec::new();
                if self.accept_op("(") {
                    if !self.is_op(")") {
                        loop {
                            fields.push(self.parse_field()?);
                            if !self.accept_op(",") {
                                break;
                            }
                        }
                    }
                    self.expect_op(")")?;
                }
                cases.push(Case { name: case_name, fields });
                if !self.accept_op(",") {
                    break;
                }
            }
            self.expect_newline()?;
        }
        Ok(Item::Enum { name, cases, line })
    }

    fn parse_function_header(&mut self) -> Result<Function> {
        let line = self.line();
        self.expect_keyword("function")?;
        let name = self.expect_ident()?;
        self.expect_op("(")?;
        let mut parameters = Vec::new();
        if !self.is_op(")") {
            loop {
                let mutable = self.accept_keyword("mutable");
                self.accept_keyword("owned");
                let name = self.expect_ident()?;
                let ty = if self.accept_op(":") { Some(self.parse_type()?) } else { None };
                let default = if self.accept_op("=") { Some(self.parse_expr()?) } else { None };
                parameters.push(Parameter { name, ty, mutable, default });
                if !self.accept_op(",") {
                    break;
                }
            }
        }
        self.expect_op(")")?;
        let result = if self.accept_op("->") { Some(self.parse_type()?) } else { None };
        Ok(Function { name, parameters, result, body: None, line })
    }

    fn parse_function(&mut self) -> Result<Function> {
        let mut function = self.parse_function_header()?;
        self.expect_op(":")?;
        function.body = Some(self.parse_block()?);
        Ok(function)
    }

    // After a ':' either an indented block or a single statement on the same line.
    fn parse_block(&mut self) -> Result<Vec<Stmt>> {
        if matches!(self.peek(), Tok::Newline) && matches!(self.peek_at(1), Tok::Indent) {
            self.advance();
            self.advance();
            let mut body = Vec::new();
            loop {
                self.skip_newlines();
                if matches!(self.peek(), Tok::Dedent | Tok::End) {
                    self.advance();
                    break;
                }
                body.push(self.parse_statement()?);
            }
            Ok(body)
        } else {
            Ok(vec![self.parse_statement()?])
        }
    }

    fn parse_otherwise(&mut self) -> Result<Option<Box<Stmt>>> {
        if self.accept_keyword("otherwise") {
            Ok(Some(Box::new(self.parse_statement()?)))
        } else {
            Ok(None)
        }
    }

    fn parse_statement(&mut self) -> Result<Stmt> {
        let line = self.line();
        let kind = match self.peek().clone() {
            Tok::Keyword("return") => {
                self.advance();
                let value = if matches!(self.peek(), Tok::Newline | Tok::Dedent | Tok::End) {
                    None
                } else {
                    Some(self.parse_expr()?)
                };
                self.expect_newline()?;
                StmtKind::Return(value)
            }
            Tok::Keyword("break") => {
                self.advance();
                self.expect_newline()?;
                StmtKind::Break
            }
            Tok::Keyword("continue") => {
                self.advance();
                self.expect_newline()?;
                StmtKind::Continue
            }
            Tok::Keyword("pass") => {
                self.advance();
                self.expect_newline()?;
                StmtKind::Pass
            }
            Tok::Keyword("if") => return self.parse_if(),
            Tok::Keyword("while") => {
                self.advance();
                let condition = self.parse_expr()?;
                self.expect_op(":")?;
                let body = self.parse_block()?;
                StmtKind::While { condition, body }
            }
            Tok::Keyword("for") => {
                self.advance();
                let name = self.expect_ident()?;
                self.expect_keyword("in")?;
                let iterable = self.parse_expr()?;
                self.expect_op(":")?;
                let body = self.parse_block()?;
                StmtKind::For { name, iterable, body }
            }
            Tok::Keyword("match") => {
                self.advance();
                let value = self.parse_expr()?;
                self.expect_op(":")?;
                self.expect_newline()?;
                if !matches!(self.advance(), Tok::Indent) {
                    return self.error("expected indented cases");
                }
                let mut arms = Vec::new();
                loop {
                    self.skip_newlines();
                    if matches!(self.peek(), Tok::Dedent | Tok::End) {
                        self.advance();
                        break;
                    }
                    self.expect_keyword("case")?;
                    let mut patterns = vec![self.parse_pattern()?];
                    while self.accept_op(",") {
                        patterns.push(self.parse_pattern()?);
                    }
                    self.expect_op(":")?;
                    let body = self.parse_block()?;
                    arms.push(MatchArm { patterns, body });
                }
                StmtKind::Match { value, arms }
            }
            Tok::Keyword("mutable") => {
                self.advance();
                let name = self.expect_ident()?;
                let ty = if self.accept_op(":") { Some(self.parse_type()?) } else { None };
                self.expect_op("=")?;
                let value = self.parse_expr()?;
                let otherwise = self.parse_otherwise()?;
                if otherwise.is_none() {
                    self.expect_newline()?;
                }
                StmtKind::Bind { name, mutable: true, ty, value, otherwise }
            }
            Tok::Ident(name) if matches!(self.peek_at(1), Tok::Op(":")) => {
                self.advance();
                self.advance();
                let ty = Some(self.parse_type()?);
                self.expect_op("=")?;
                let value = self.parse_expr()?;
                let otherwise = self.parse_otherwise()?;
                if otherwise.is_none() {
                    self.expect_newline()?;
                }
                StmtKind::Bind { name, mutable: false, ty, value, otherwise }
            }
            _ => {
                let target = self.parse_expr()?;
                let op = match self.peek() {
                    Tok::Op(op @ ("=" | "+=" | "-=" | "*=" | "/=")) => Some(*op),
                    _ => None,
                };
                if let Some(op) = op {
                    self.advance();
                    let value = self.parse_expr()?;
                    // A plain name assigned with '=' declares or reassigns; the checker decides.
                    if let (ExprKind::Name(name), "=") = (&target.kind, op) {
                        let otherwise = self.parse_otherwise()?;
                        if otherwise.is_none() {
                            self.expect_newline()?;
                        }
                        StmtKind::Bind { name: name.clone(), mutable: false, ty: None, value, otherwise }
                    } else {
                        self.expect_newline()?;
                        StmtKind::Assign { target, op, value }
                    }
                } else {
                    let otherwise = self.parse_otherwise()?;
                    if otherwise.is_none() {
                        self.expect_newline()?;
                    }
                    StmtKind::Expr { value: target, otherwise }
                }
            }
        };
        Ok(Stmt { kind, line })
    }

    fn parse_if(&mut self) -> Result<Stmt> {
        let line = self.line();
        self.expect_keyword("if")?;
        let condition = self.parse_expr()?;
        self.expect_op(":")?;
        let then = self.parse_block()?;
        self.skip_newlines_before_else();
        let otherwise = if self.accept_keyword("else") {
            if self.is_keyword("if") {
                vec![self.parse_if()?]
            } else {
                self.expect_op(":")?;
                self.parse_block()?
            }
        } else {
            Vec::new()
        };
        Ok(Stmt { kind: StmtKind::If { condition, then, otherwise }, line })
    }

    fn skip_newlines_before_else(&mut self) {
        let mut offset = 0;
        while matches!(self.peek_at(offset), Tok::Newline) {
            offset += 1;
        }
        if matches!(self.peek_at(offset), Tok::Keyword("else")) {
            self.position += offset;
        }
    }

    fn parse_pattern(&mut self) -> Result<Pattern> {
        match self.peek().clone() {
            Tok::Ident(name) if name == "_" => {
                self.advance();
                Ok(Pattern::Wildcard)
            }
            Tok::Ident(name) => {
                self.advance();
                let mut bindings = Vec::new();
                if self.accept_op("(") {
                    if !self.is_op(")") {
                        loop {
                            bindings.push(self.expect_ident()?);
                            if !self.accept_op(",") {
                                break;
                            }
                        }
                    }
                    self.expect_op(")")?;
                }
                Ok(Pattern::Case { name, bindings })
            }
            _ => Ok(Pattern::Literal(self.parse_unary()?)),
        }
    }

    pub fn parse_expr(&mut self) -> Result<Expr> {
        self.parse_or()
    }

    fn parse_or(&mut self) -> Result<Expr> {
        let mut left = self.parse_and()?;
        while self.is_keyword("or") {
            let line = self.line();
            self.advance();
            let right = self.parse_and()?;
            left = Expr { kind: ExprKind::Binary("or", Box::new(left), Box::new(right)), line };
        }
        Ok(left)
    }

    fn parse_and(&mut self) -> Result<Expr> {
        let mut left = self.parse_not()?;
        while self.is_keyword("and") {
            let line = self.line();
            self.advance();
            let right = self.parse_not()?;
            left = Expr { kind: ExprKind::Binary("and", Box::new(left), Box::new(right)), line };
        }
        Ok(left)
    }

    fn parse_not(&mut self) -> Result<Expr> {
        if self.is_keyword("not") {
            let line = self.line();
            self.advance();
            let operand = self.parse_not()?;
            return Ok(Expr { kind: ExprKind::Unary("not", Box::new(operand)), line });
        }
        self.parse_comparison()
    }

    fn parse_comparison(&mut self) -> Result<Expr> {
        let left = self.parse_range()?;
        let op = match self.peek() {
            Tok::Op(op @ ("==" | "!=" | "<" | "<=" | ">" | ">=")) => *op,
            _ => return Ok(left),
        };
        let line = self.line();
        self.advance();
        let right = self.parse_range()?;
        Ok(Expr { kind: ExprKind::Binary(op, Box::new(left), Box::new(right)), line })
    }

    fn parse_range(&mut self) -> Result<Expr> {
        let start = self.parse_additive()?;
        let inclusive = if self.is_keyword("until") {
            false
        } else if self.is_keyword("through") {
            true
        } else {
            return Ok(start);
        };
        let line = self.line();
        self.advance();
        let end = self.parse_additive()?;
        Ok(Expr { kind: ExprKind::Range { start: Box::new(start), end: Box::new(end), inclusive }, line })
    }

    fn parse_additive(&mut self) -> Result<Expr> {
        let mut left = self.parse_multiplicative()?;
        loop {
            let op = match self.peek() {
                Tok::Op(op @ ("+" | "-")) => *op,
                _ => return Ok(left),
            };
            let line = self.line();
            self.advance();
            let right = self.parse_multiplicative()?;
            left = Expr { kind: ExprKind::Binary(op, Box::new(left), Box::new(right)), line };
        }
    }

    fn parse_multiplicative(&mut self) -> Result<Expr> {
        let mut left = self.parse_unary()?;
        loop {
            let op = match self.peek() {
                Tok::Op(op @ ("*" | "/" | "%")) => *op,
                _ => return Ok(left),
            };
            let line = self.line();
            self.advance();
            let right = self.parse_unary()?;
            left = Expr { kind: ExprKind::Binary(op, Box::new(left), Box::new(right)), line };
        }
    }

    fn parse_unary(&mut self) -> Result<Expr> {
        if self.is_op("-") {
            let line = self.line();
            self.advance();
            let operand = self.parse_unary()?;
            return Ok(Expr { kind: ExprKind::Unary("-", Box::new(operand)), line });
        }
        self.parse_postfix()
    }

    fn parse_arguments(&mut self) -> Result<Vec<Argument>> {
        let mut arguments = Vec::new();
        if !self.is_op(")") {
            loop {
                let label = match (self.peek().clone(), self.peek_at(1)) {
                    (Tok::Ident(name), Tok::Op(":")) => {
                        self.advance();
                        self.advance();
                        Some(name)
                    }
                    _ => None,
                };
                self.accept_keyword("mutable");
                let value = self.parse_expr()?;
                arguments.push(Argument { label, value });
                if !self.accept_op(",") {
                    break;
                }
            }
        }
        self.expect_op(")")?;
        Ok(arguments)
    }

    fn parse_postfix(&mut self) -> Result<Expr> {
        let mut expr = self.parse_primary()?;
        loop {
            let line = self.line();
            if self.accept_op("(") {
                let arguments = self.parse_arguments()?;
                expr = Expr { kind: ExprKind::Call(Box::new(expr), arguments), line };
            } else if self.accept_op(".") {
                let name = self.expect_ident()?;
                expr = Expr { kind: ExprKind::Field(Box::new(expr), name), line };
            } else if self.is_op("[") {
                // Name[Type, …] is a generic instantiation; anything else indexes.
                let generic = matches!(expr.kind, ExprKind::Name(ref n) if n.starts_with(|c: char| c.is_ascii_uppercase()));
                self.advance();
                if generic {
                    let mut arguments = vec![self.parse_type()?];
                    while self.accept_op(",") {
                        arguments.push(self.parse_type()?);
                    }
                    self.expect_op("]")?;
                    expr = Expr { kind: ExprKind::Generic(Box::new(expr), arguments), line };
                } else {
                    let index = self.parse_expr()?;
                    self.expect_op("]")?;
                    expr = Expr { kind: ExprKind::Index(Box::new(expr), Box::new(index)), line };
                }
            } else {
                return Ok(expr);
            }
        }
    }

    fn parse_primary(&mut self) -> Result<Expr> {
        let line = self.line();
        let kind = match self.advance() {
            Tok::Int(value) => ExprKind::Int(value),
            Tok::Float(value) => ExprKind::Float(value),
            Tok::Str(value) => ExprKind::Str(value),
            Tok::Keyword("true") => ExprKind::Bool(true),
            Tok::Keyword("false") => ExprKind::Bool(false),
            Tok::Ident(name) => ExprKind::Name(name),
            Tok::Op("(") => {
                let inner = self.parse_expr()?;
                self.expect_op(")")?;
                return Ok(inner);
            }
            _ => {
                self.position -= 1;
                return self.error("expected an expression");
            }
        };
        Ok(Expr { kind, line })
    }
}
