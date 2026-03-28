import gleam/json
import gleam/option.{Some}
import gleetube/decoder/search_decoder

pub fn decode_search_list_response_test() {
  let body =
    "{
    \"kind\": \"youtube#searchListResponse\",
    \"regionCode\": \"US\",
    \"pageInfo\": {\"totalResults\": 1000000, \"resultsPerPage\": 5},
    \"items\": [{
      \"kind\": \"youtube#searchResult\",
      \"id\": {\"kind\": \"youtube#video\", \"videoId\": \"dQw4w9WgXcQ\"},
      \"snippet\": {
        \"publishedAt\": \"2009-10-25T06:57:33Z\",
        \"channelId\": \"UCuAXFkgsw1L7xaCfnd5JJOw\",
        \"title\": \"Rick Astley - Never Gonna Give You Up\",
        \"description\": \"Official video\",
        \"channelTitle\": \"Rick Astley\",
        \"liveBroadcastContent\": \"none\"
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, search_decoder.search_list_response_decoder())
  let assert Some("US") = resp.region_code
  let assert [result] = resp.items
  let assert Some(id) = result.id
  let assert Some("dQw4w9WgXcQ") = id.video_id
  let assert Some(snippet) = result.snippet
  let assert Some("Rick Astley - Never Gonna Give You Up") = snippet.title
}
