import gleetube
import gleetube/auth
import gleetube/client
import gleetube/config
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn new_with_api_key_test() {
  let c = gleetube.new("test_key")
  let cfg = client.config(c)
  let assert True = cfg.base_url == config.default_base_url
  let assert True = cfg.timeout_ms == config.default_timeout_ms
}

pub fn new_with_token_test() {
  let _client = gleetube.new_with_token("test_token")
  Nil
}

pub fn new_with_config_test() {
  let c =
    auth.api_key("test_key")
    |> config.new()
    |> config.with_timeout(5000)
    |> config.with_base_url("http://localhost:8080")
    |> gleetube.new_with_config()
  let cfg = client.config(c)
  let assert True = cfg.base_url == "http://localhost:8080"
  let assert True = cfg.timeout_ms == 5000
}
