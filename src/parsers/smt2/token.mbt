///|
#derive(Eq)
pub(all) enum TokenKind {
  LParen
  RParen
  Symbol(String)
  StringToken(String)
  Eof
}

///|
#deprecated
#doc(hidden)
pub extend TokenKind with Eq::{not_equal, equal}

///|
#derive(Eq)
pub(all) struct Token {
  kind : TokenKind
  span : @source.SourceSpan
}

///|
#deprecated
#doc(hidden)
pub extend Token with Eq::{not_equal, equal}

///|
pub fn Token::lparen(span : @source.SourceSpan) -> Token {
  { kind: LParen, span, }
}

///|
pub fn Token::rparen(span : @source.SourceSpan) -> Token {
  { kind: RParen, span, }
}

///|
pub fn Token::symbol(value : String, span : @source.SourceSpan) -> Token {
  { kind: Symbol(value), span, }
}

///|
pub fn Token::string_lit(value : String, span : @source.SourceSpan) -> Token {
  { kind: StringToken(value), span, }
}

///|
pub fn Token::eof(span : @source.SourceSpan) -> Token {
  { kind: Eof, span, }
}
