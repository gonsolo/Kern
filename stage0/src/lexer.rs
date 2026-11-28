use std::fmt;

#[derive(Debug, Clone, PartialEq)]
pub enum Tok {
    Ident(String),
    Keyword(&'static str),
    Int(i64),
    Float(f64),
    Str(String),
    Op(&'static str),
    Newline,
    Indent,
    Dedent,
    End,
}

#[derive(Debug, Clone)]
pub struct Token {
    pub tok: Tok,
    pub line: usize,
    pub column: usize,
}

#[derive(Debug)]
pub struct LexError {
    pub line: usize,
    pub column: usize,
    pub message: String,
}

impl fmt::Display for LexError {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "{}:{}: {}", self.line, self.column, self.message)
    }
}

const KEYWORDS: &[&str] = &[
    "and", "as", "break", "case", "continue", "do", "else", "enum", "external", "false", "for",
    "from", "function", "if", "import", "in", "match", "mutable", "not", "or", "otherwise",
    "owned", "pass", "proof", "return", "struct", "theorem", "through", "true", "until", "while", "with",
];

// Longest first, so that "->" wins over "-".
const OPERATORS: &[&str] = &[
    "==", "!=", "<=", ">=", "->", "+=", "-=", "*=", "/=", "(", ")", "[", "]", ",", ":", ".", "+",
    "-", "*", "/", "%", "<", ">", "=",
];

pub fn tokenize(source: &str) -> Result<Vec<Token>, LexError> {
    let bytes = source.as_bytes();
    let mut tokens: Vec<Token> = Vec::new();
    let mut indents: Vec<usize> = vec![0];
    let mut depth = 0usize;
    let mut i = 0usize;
    let mut line = 1usize;
    let mut line_start = 0usize;
    let mut at_line_start = true;

    let error = |line: usize, column: usize, message: &str| LexError {
        line,
        column,
        message: message.to_string(),
    };

    while i <= bytes.len() {
        if at_line_start && depth == 0 {
            let mut j = i;
            while j < bytes.len() && bytes[j] == b' ' {
                j += 1;
            }
            if j < bytes.len() && bytes[j] == b'\t' {
                return Err(error(line, j - line_start + 1, "tabs are not allowed for indentation"));
            }
            let blank = j >= bytes.len() || bytes[j] == b'\n' || bytes[j] == b'#';
            if blank && j < bytes.len() {
                while j < bytes.len() && bytes[j] != b'\n' {
                    j += 1;
                }
                if j < bytes.len() {
                    j += 1;
                    line += 1;
                    line_start = j;
                }
                i = j;
                continue;
            }
            let indent = if j >= bytes.len() { 0 } else { j - line_start };
            let top = *indents.last().unwrap();
            let after_colon = matches!(tokens.last(), Some(Token { tok: Tok::Op(":"), .. }));
            let column = indent + 1;
            if indent > top {
                if after_colon {
                    indents.push(indent);
                    tokens.push(Token { tok: Tok::Newline, line, column: 1 });
                    tokens.push(Token { tok: Tok::Indent, line, column });
                }
                // Otherwise a continuation line: no newline, no indent.
            } else {
                if !tokens.is_empty() && !matches!(tokens.last().unwrap().tok, Tok::Newline | Tok::Indent | Tok::Dedent) {
                    tokens.push(Token { tok: Tok::Newline, line, column: 1 });
                }
                while indent < *indents.last().unwrap() {
                    indents.pop();
                    tokens.push(Token { tok: Tok::Dedent, line, column });
                }
                if indent != *indents.last().unwrap() {
                    return Err(error(line, column, "indentation does not match any enclosing block"));
                }
            }
            at_line_start = false;
            i = j;
            if j >= bytes.len() {
                break;
            }
            continue;
        }
        if i >= bytes.len() {
            break;
        }
        let c = bytes[i];
        let column = i - line_start + 1;
        match c {
            b'\n' => {
                i += 1;
                line += 1;
                line_start = i;
                at_line_start = true;
            }
            b' ' | b'\r' => i += 1,
            b'#' => {
                while i < bytes.len() && bytes[i] != b'\n' {
                    i += 1;
                }
            }
            b'"' => {
                let mut text = Vec::new();
                i += 1;
                loop {
                    if i >= bytes.len() || bytes[i] == b'\n' {
                        return Err(error(line, column, "unterminated string"));
                    }
                    let b = bytes[i];
                    if b == b'"' {
                        i += 1;
                        break;
                    }
                    if b == b'\\' {
                        i += 1;
                        let escaped = match bytes.get(i) {
                            Some(b'n') => b'\n',
                            Some(b't') => b'\t',
                            Some(b'\\') => b'\\',
                            Some(b'"') => b'"',
                            Some(b'0') => 0,
                            _ => return Err(error(line, i - line_start + 1, "unknown escape")),
                        };
                        text.push(escaped);
                    } else {
                        text.push(b);
                    }
                    i += 1;
                }
                let text = String::from_utf8(text).map_err(|_| error(line, column, "invalid UTF-8"))?;
                tokens.push(Token { tok: Tok::Str(text), line, column });
            }
            b'0'..=b'9' => {
                let start = i;
                let (radix, digits_start) = if c == b'0' && matches!(bytes.get(i + 1), Some(b'x') | Some(b'b')) {
                    (if bytes[i + 1] == b'x' { 16 } else { 2 }, i + 2)
                } else {
                    (10, i)
                };
                i = digits_start;
                let mut is_float = false;
                while i < bytes.len() {
                    let b = bytes[i];
                    let digit = (b as char).is_digit(radix) || b == b'_';
                    let point = radix == 10 && b == b'.' && !is_float
                        && matches!(bytes.get(i + 1), Some(b'0'..=b'9'));
                    let exponent = radix == 10 && (b == b'e' || b == b'E')
                        && matches!(bytes.get(i + 1), Some(b'0'..=b'9') | Some(b'-') | Some(b'+'));
                    if digit {
                        i += 1;
                    } else if point {
                        is_float = true;
                        i += 1;
                    } else if exponent {
                        is_float = true;
                        i += 2;
                    } else {
                        break;
                    }
                }
                let text: String = source[digits_start..i].chars().filter(|&ch| ch != '_').collect();
                let tok = if is_float {
                    Tok::Float(text.parse().map_err(|_| error(line, column, "invalid float"))?)
                } else {
                    Tok::Int(i64::from_str_radix(&text, radix).map_err(|_| error(line, column, "invalid integer"))?)
                };
                let _ = start;
                tokens.push(Token { tok, line, column });
            }
            b'a'..=b'z' | b'A'..=b'Z' | b'_' => {
                let start = i;
                while i < bytes.len() && (bytes[i].is_ascii_alphanumeric() || bytes[i] == b'_') {
                    i += 1;
                }
                let word = &source[start..i];
                let tok = match KEYWORDS.iter().find(|&&k| k == word) {
                    Some(k) => Tok::Keyword(k),
                    None => Tok::Ident(word.to_string()),
                };
                tokens.push(Token { tok, line, column });
            }
            _ => {
                let rest = &source[i..];
                let op = OPERATORS.iter().find(|&&op| rest.starts_with(op));
                match op {
                    Some(&op) => {
                        match op {
                            "(" | "[" => depth += 1,
                            ")" | "]" => depth = depth.saturating_sub(1),
                            _ => {}
                        }
                        tokens.push(Token { tok: Tok::Op(op), line, column });
                        i += op.len();
                    }
                    None => return Err(error(line, column, &format!("unexpected character '{}'", c as char))),
                }
            }
        }
    }
    let end_line = line;
    if !tokens.is_empty() && !matches!(tokens.last().unwrap().tok, Tok::Newline | Tok::Dedent) {
        tokens.push(Token { tok: Tok::Newline, line: end_line, column: 1 });
    }
    while indents.len() > 1 {
        indents.pop();
        tokens.push(Token { tok: Tok::Dedent, line: end_line, column: 1 });
    }
    tokens.push(Token { tok: Tok::End, line: end_line, column: 1 });
    Ok(tokens)
}
