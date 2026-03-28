import gleetube/auth

pub fn api_key_apply_to_query_test() {
  let result = auth.apply_to_query(auth.api_key("test_key"), [])
  let assert [#("key", "test_key")] = result
}

pub fn api_key_apply_to_headers_test() {
  let result = auth.apply_to_headers(auth.api_key("test_key"), [])
  let assert [] = result
}

pub fn bearer_token_apply_to_headers_test() {
  let result = auth.apply_to_headers(auth.bearer_token("my_token"), [])
  let assert [#("authorization", "Bearer my_token")] = result
}

pub fn bearer_token_apply_to_query_test() {
  let result = auth.apply_to_query(auth.bearer_token("my_token"), [])
  let assert [] = result
}

pub fn api_key_preserves_existing_params_test() {
  let result = auth.apply_to_query(auth.api_key("k"), [#("part", "snippet")])
  let assert [#("key", "k"), #("part", "snippet")] = result
}
