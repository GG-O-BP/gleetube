import gleam/json
import gleam/option.{None, Some}
import gleetube/decoder/playlist_decoder
import gleetube/decoder/playlist_item_decoder

pub fn decode_playlist_list_response_test() {
  let body =
    "{
    \"kind\": \"youtube#playlistListResponse\",
    \"items\": [{
      \"id\": \"PLrAXtmErZgOeiKm4sgNOknGvNjby9efdf\",
      \"snippet\": {
        \"title\": \"My Playlist\",
        \"channelId\": \"UC123\",
        \"channelTitle\": \"Test Channel\"
      },
      \"contentDetails\": {\"itemCount\": 42},
      \"status\": {\"privacyStatus\": \"public\"}
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, playlist_decoder.playlist_list_response_decoder())
  let assert [pl] = resp.items
  let assert Some("PLrAXtmErZgOeiKm4sgNOknGvNjby9efdf") = pl.id
  let assert Some(snippet) = pl.snippet
  let assert Some("My Playlist") = snippet.title
  let assert Some(cd) = pl.content_details
  let assert Some(42) = cd.item_count
  let assert Some(status) = pl.status
  let assert Some("public") = status.privacy_status
}

pub fn decode_playlist_item_list_response_test() {
  let body =
    "{
    \"items\": [{
      \"id\": \"UExPdEdR\",
      \"snippet\": {
        \"playlistId\": \"PL123\",
        \"position\": 0,
        \"resourceId\": {\"kind\": \"youtube#video\", \"videoId\": \"abc123\"}
      },
      \"contentDetails\": {\"videoId\": \"abc123\"}
    }]
  }"

  let assert Ok(resp) =
    json.parse(
      body,
      playlist_item_decoder.playlist_item_list_response_decoder(),
    )
  let assert [item] = resp.items
  let assert Some(snippet) = item.snippet
  let assert Some("PL123") = snippet.playlist_id
  let assert Some(0) = snippet.position
  let assert Some(rid) = snippet.resource_id
  let assert Some("abc123") = rid.video_id
  let assert Some(cd) = item.content_details
  let assert Some("abc123") = cd.video_id
}

pub fn decode_empty_playlist_test() {
  let body = "{\"items\": []}"
  let assert Ok(resp) =
    json.parse(body, playlist_decoder.playlist_list_response_decoder())
  let assert [] = resp.items
  let assert None = resp.next_page_token
}
