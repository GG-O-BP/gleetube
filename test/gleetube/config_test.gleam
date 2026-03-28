import gleetube/auth
import gleetube/config

pub fn new_defaults_test() {
  let cfg = config.new(auth.api_key("k"))
  let assert True = cfg.base_url == config.default_base_url
  let assert True = cfg.timeout_ms == config.default_timeout_ms
}

pub fn with_base_url_test() {
  let cfg =
    config.new(auth.api_key("k"))
    |> config.with_base_url("http://localhost:9999")
  let assert True = cfg.base_url == "http://localhost:9999"
  let assert True = cfg.timeout_ms == config.default_timeout_ms
}

pub fn with_timeout_test() {
  let cfg =
    config.new(auth.api_key("k"))
    |> config.with_timeout(5000)
  let assert True = cfg.timeout_ms == 5000
  let assert True = cfg.base_url == config.default_base_url
}

pub fn chained_config_test() {
  let cfg =
    config.new(auth.api_key("k"))
    |> config.with_base_url("http://test")
    |> config.with_timeout(1000)
  let assert True = cfg.base_url == "http://test"
  let assert True = cfg.timeout_ms == 1000
}
