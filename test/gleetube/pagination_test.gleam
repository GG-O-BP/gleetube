import gleam/list
import gleam/option
import gleetube/error
import gleetube/pagination

pub fn list_all_single_page_test() {
  let fetch = fn(_token) {
    Ok(pagination.Page(items: [1, 2, 3], next_page_token: option.None))
  }
  let assert Ok([1, 2, 3]) = pagination.list_all(fetch)
}

pub fn list_all_multiple_pages_test() {
  // Simulate 3 pages: [1,2], [3,4], [5]
  let fetch = fn(token) {
    case token {
      option.None ->
        Ok(pagination.Page(items: [1, 2], next_page_token: option.Some("page2")))
      option.Some("page2") ->
        Ok(pagination.Page(items: [3, 4], next_page_token: option.Some("page3")))
      option.Some("page3") ->
        Ok(pagination.Page(items: [5], next_page_token: option.None))
      _ -> Error(error.HttpError(message: "unexpected token"))
    }
  }
  let assert Ok([1, 2, 3, 4, 5]) = pagination.list_all(fetch)
}

pub fn list_all_empty_test() {
  let fetch = fn(_token) {
    Ok(pagination.Page(items: [], next_page_token: option.None))
  }
  let assert Ok([]) = pagination.list_all(fetch)
}

pub fn list_all_error_propagation_test() {
  let fetch = fn(_token) {
    Error(error.HttpError(message: "connection failed"))
  }
  let assert Error(error.HttpError(message: "connection failed")) =
    pagination.list_all(fetch)
}

pub fn list_up_to_test() {
  let fetch = fn(token) {
    case token {
      option.None ->
        Ok(pagination.Page(
          items: [1, 2, 3],
          next_page_token: option.Some("page2"),
        ))
      option.Some("page2") ->
        Ok(pagination.Page(
          items: [4, 5, 6],
          next_page_token: option.Some("page3"),
        ))
      _ -> Ok(pagination.Page(items: [7, 8, 9], next_page_token: option.None))
    }
  }
  // Request at most 5 items — should stop after 2 pages
  let assert Ok(items) = pagination.list_up_to(fetch, max_count: 5)
  let assert True = list.length(items) <= 6
  // At least got items from first page
  let assert True = list.length(items) >= 3
}
