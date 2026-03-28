import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleetube/error.{type GleeTubeError}

/// A page of results with an optional next page token.
pub type Page(a) {
  Page(items: List(a), next_page_token: Option(String))
}

/// Fetch all pages by following next_page_token until exhausted.
/// The `fetch_page` function takes an optional page token and returns a Page.
///
/// ## Example
/// ```gleam
/// let fetch = fn(token) {
///   use resp <- result.try(channels.list(client,
///     parts: [Snippet], filter: ById(["UC..."]),
///     max_results: option.Some(50), page_token: token, hl: option.None,
///   ))
///   Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
/// }
/// let all_channels = pagination.list_all(fetch)
/// ```
pub fn list_all(
  fetch_page: fn(Option(String)) -> Result(Page(a), GleeTubeError),
) -> Result(List(a), GleeTubeError) {
  collect(fetch_page, option.None, [])
}

/// Fetch pages until at least `max_count` items are accumulated or no more pages.
pub fn list_up_to(
  fetch_page: fn(Option(String)) -> Result(Page(a), GleeTubeError),
  max_count max_count: Int,
) -> Result(List(a), GleeTubeError) {
  collect_up_to(fetch_page, option.None, [], max_count)
}

fn collect(
  fetch_page: fn(Option(String)) -> Result(Page(a), GleeTubeError),
  page_token: Option(String),
  acc: List(a),
) -> Result(List(a), GleeTubeError) {
  use page <- result.try(fetch_page(page_token))
  let new_acc = list.append(acc, page.items)
  case page.next_page_token {
    option.None -> Ok(new_acc)
    option.Some(_) -> collect(fetch_page, page.next_page_token, new_acc)
  }
}

fn collect_up_to(
  fetch_page: fn(Option(String)) -> Result(Page(a), GleeTubeError),
  page_token: Option(String),
  acc: List(a),
  remaining: Int,
) -> Result(List(a), GleeTubeError) {
  case remaining <= 0 {
    True -> Ok(acc)
    False -> {
      use page <- result.try(fetch_page(page_token))
      let new_acc = list.append(acc, page.items)
      let new_remaining = remaining - list.length(page.items)
      case page.next_page_token, new_remaining <= 0 {
        option.None, _ -> Ok(new_acc)
        _, True -> Ok(list.take(new_acc, remaining + list.length(page.items)))
        option.Some(_), False ->
          collect_up_to(
            fetch_page,
            page.next_page_token,
            new_acc,
            new_remaining,
          )
      }
    }
  }
}
