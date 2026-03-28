import gleetube/util

pub fn parse_duration_full_test() {
  let assert Ok(3723) = util.parse_duration("PT1H2M3S")
}

pub fn parse_duration_hours_minutes_test() {
  let assert Ok(3720) = util.parse_duration("PT1H2M")
}

pub fn parse_duration_minutes_seconds_test() {
  let assert Ok(150) = util.parse_duration("PT2M30S")
}

pub fn parse_duration_seconds_only_test() {
  let assert Ok(30) = util.parse_duration("PT30S")
}

pub fn parse_duration_minutes_only_test() {
  let assert Ok(300) = util.parse_duration("PT5M")
}

pub fn parse_duration_hours_only_test() {
  let assert Ok(3600) = util.parse_duration("PT1H")
}

pub fn parse_duration_zero_seconds_test() {
  let assert Ok(0) = util.parse_duration("PT0S")
}

pub fn parse_duration_p0d_test() {
  let assert Ok(0) = util.parse_duration("P0D")
}

pub fn parse_duration_large_values_test() {
  let assert Ok(52_563) = util.parse_duration("PT14H35M63S")
}

pub fn parse_duration_invalid_test() {
  let assert Error(Nil) = util.parse_duration("invalid")
}

pub fn parse_duration_empty_test() {
  let assert Error(Nil) = util.parse_duration("")
}

pub fn parse_duration_no_prefix_test() {
  let assert Error(Nil) = util.parse_duration("T1H2M3S")
}
