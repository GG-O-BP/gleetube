import gleam/json
import gleam/list
import gleam/option.{type Option}

/// Encode an optional string field. Returns empty list if None.
pub fn optional_string(
  key: String,
  value: Option(String),
) -> List(#(String, json.Json)) {
  case value {
    option.Some(v) -> [#(key, json.string(v))]
    option.None -> []
  }
}

/// Encode an optional int field.
pub fn optional_int(
  key: String,
  value: Option(Int),
) -> List(#(String, json.Json)) {
  case value {
    option.Some(v) -> [#(key, json.int(v))]
    option.None -> []
  }
}

/// Encode an optional bool field.
pub fn optional_bool(
  key: String,
  value: Option(Bool),
) -> List(#(String, json.Json)) {
  case value {
    option.Some(v) -> [#(key, json.bool(v))]
    option.None -> []
  }
}

/// Encode an optional nested object field.
pub fn optional_object(
  key: String,
  value: Option(a),
  encoder: fn(a) -> json.Json,
) -> List(#(String, json.Json)) {
  case value {
    option.Some(v) -> [#(key, encoder(v))]
    option.None -> []
  }
}

/// Encode an optional list of strings field.
pub fn optional_string_list(
  key: String,
  value: Option(List(String)),
) -> List(#(String, json.Json)) {
  case value {
    option.Some(v) -> [#(key, json.array(v, json.string))]
    option.None -> []
  }
}

/// Encode a required string field.
pub fn required_string(key: String, value: String) -> List(#(String, json.Json)) {
  [#(key, json.string(value))]
}

/// Encode a required int field.
pub fn required_int(key: String, value: Int) -> List(#(String, json.Json)) {
  [#(key, json.int(value))]
}

/// Encode an optional list of objects field.
pub fn optional_list(
  key: String,
  value: Option(List(a)),
  encoder: fn(a) -> json.Json,
) -> List(#(String, json.Json)) {
  case value {
    option.Some(v) -> [#(key, json.array(v, encoder))]
    option.None -> []
  }
}

/// Flatten a list of optional field lists into a single list.
pub fn fields(entries: List(List(#(String, json.Json)))) -> json.Json {
  json.object(list.flatten(entries))
}
