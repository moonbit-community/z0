///|
#derive(Eq)
pub(all) suberror ParseError {
  ParseError(String, @source.SourceSpan?)
}

///|
#deprecated
#doc(hidden)
pub extend ParseError with Eq::{not_equal, equal}

///|
pub fn ParseError::prefix(_self : ParseError) -> String {
  "parse"
}

///|
pub fn ParseError::format(self : ParseError) -> String {
  match self {
    ParseError(message, Some(span)) => "\{span}: \{message}"
    ParseError(message, None) => "\{self.prefix()}: \{message}"
  }
}

///|
pub impl Show for ParseError with fn output(self, logger) {
  logger.write_string(self.format())
}

///|
#deprecated
#doc(hidden)
pub extend ParseError with Show::{to_string, output}
