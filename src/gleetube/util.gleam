import gleam/int
import gleam/string

/// Parse an ISO 8601 duration string to total seconds.
/// Handles YouTube's duration format: `PT[nH][nM][nS]` and `P0D`.
///
/// ## Examples
/// ```gleam
/// parse_duration("PT1H2M3S")  // -> Ok(3723)
/// parse_duration("PT30S")     // -> Ok(30)
/// parse_duration("P0D")       // -> Ok(0)
/// parse_duration("invalid")   // -> Error(Nil)
/// ```
pub fn parse_duration(iso: String) -> Result(Int, Nil) {
  case string.starts_with(iso, "P") {
    False -> Error(Nil)
    True -> {
      let rest = string.drop_start(iso, 1)
      case string.split_once(rest, "T") {
        // Has time part: "...T..."
        Ok(#(_date_part, time_part)) -> parse_time_part(time_part, 0)
        // No T — handle "0D" style
        Error(Nil) -> parse_date_only(rest)
      }
    }
  }
}

fn parse_time_part(s: String, acc: Int) -> Result(Int, Nil) {
  case s {
    "" -> Ok(acc)
    _ -> {
      case extract_component(s, "H") {
        Ok(#(n, rest)) -> parse_time_part(rest, acc + n * 3600)
        Error(Nil) ->
          case extract_component(s, "M") {
            Ok(#(n, rest)) -> parse_time_part(rest, acc + n * 60)
            Error(Nil) ->
              case extract_component(s, "S") {
                Ok(#(n, rest)) -> parse_time_part(rest, acc + n)
                Error(Nil) -> Error(Nil)
              }
          }
      }
    }
  }
}

fn parse_date_only(s: String) -> Result(Int, Nil) {
  case extract_component(s, "D") {
    Ok(#(n, _rest)) -> Ok(n * 86_400)
    Error(Nil) -> Error(Nil)
  }
}

fn extract_component(s: String, suffix: String) -> Result(#(Int, String), Nil) {
  case string.split_once(s, suffix) {
    Ok(#(num_str, rest)) ->
      case int.parse(num_str) {
        Ok(n) -> Ok(#(n, rest))
        Error(Nil) -> Error(Nil)
      }
    Error(Nil) -> Error(Nil)
  }
}
