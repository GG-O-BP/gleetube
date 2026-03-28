import gleam/int
import gleam/option.{type Option}

/// Append a required string parameter.
pub fn required(
  params: List(#(String, String)),
  key: String,
  value: String,
) -> List(#(String, String)) {
  [#(key, value), ..params]
}

/// Append an optional string parameter (only if Some).
pub fn optional_string(
  params: List(#(String, String)),
  key: String,
  value: Option(String),
) -> List(#(String, String)) {
  case value {
    option.Some(v) -> [#(key, v), ..params]
    option.None -> params
  }
}

/// Append an optional int parameter (only if Some).
pub fn optional_int(
  params: List(#(String, String)),
  key: String,
  value: Option(Int),
) -> List(#(String, String)) {
  case value {
    option.Some(v) -> [#(key, int.to_string(v)), ..params]
    option.None -> params
  }
}

/// Append an optional bool parameter (only if Some).
pub fn optional_bool(
  params: List(#(String, String)),
  key: String,
  value: Option(Bool),
) -> List(#(String, String)) {
  case value {
    option.Some(True) -> [#(key, "true"), ..params]
    option.Some(False) -> [#(key, "false"), ..params]
    option.None -> params
  }
}
