import gleam/json
import gleam/option.{None, Some}
import gleetube/decoder/channel_decoder

pub fn decode_full_channel_list_response_test() {
  let body =
    "{
    \"kind\": \"youtube#channelListResponse\",
    \"etag\": \"abc123\",
    \"pageInfo\": {\"totalResults\": 1, \"resultsPerPage\": 5},
    \"items\": [{
      \"kind\": \"youtube#channel\",
      \"etag\": \"xyz789\",
      \"id\": \"UC_x5XG1OV2P6uZZ5FSM9Ttw\",
      \"snippet\": {
        \"title\": \"Google Developers\",
        \"description\": \"The Google Developers channel.\",
        \"customUrl\": \"@googledevelopers\",
        \"publishedAt\": \"2007-08-23T00:34:43Z\",
        \"thumbnails\": {
          \"default\": {\"url\": \"https://example.com/default.jpg\", \"width\": 88, \"height\": 88},
          \"high\": {\"url\": \"https://example.com/high.jpg\", \"width\": 800, \"height\": 800}
        },
        \"country\": \"US\"
      },
      \"statistics\": {
        \"viewCount\": \"123456789\",
        \"subscriberCount\": \"1000000\",
        \"hiddenSubscriberCount\": false,
        \"videoCount\": \"5000\"
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, channel_decoder.channel_list_response_decoder())

  let assert Some("youtube#channelListResponse") = resp.kind
  let assert Some("abc123") = resp.etag
  let assert None = resp.next_page_token
  let assert None = resp.prev_page_token

  let assert Some(page_info) = resp.page_info
  let assert True = page_info.total_results == 1
  let assert True = page_info.results_per_page == 5

  let assert [channel] = resp.items
  let assert Some("UC_x5XG1OV2P6uZZ5FSM9Ttw") = channel.id

  let assert Some(snippet) = channel.snippet
  let assert Some("Google Developers") = snippet.title
  let assert Some("@googledevelopers") = snippet.custom_url
  let assert Some("US") = snippet.country

  let assert Some(thumbnails) = snippet.thumbnails
  let assert Some(default_thumb) = thumbnails.default
  let assert True = default_thumb.url == "https://example.com/default.jpg"
  let assert Some(88) = default_thumb.width
  let assert None = thumbnails.medium
  let assert None = thumbnails.standard

  let assert Some(stats) = channel.statistics
  let assert Some("123456789") = stats.view_count
  let assert Some("1000000") = stats.subscriber_count
  let assert Some(False) = stats.hidden_subscriber_count
  let assert Some("5000") = stats.video_count
}

pub fn decode_minimal_channel_list_response_test() {
  let body = "{\"items\": []}"

  let assert Ok(resp) =
    json.parse(body, channel_decoder.channel_list_response_decoder())

  let assert None = resp.kind
  let assert None = resp.etag
  let assert None = resp.page_info
  let assert [] = resp.items
}

pub fn decode_channel_with_content_details_test() {
  let body =
    "{
    \"items\": [{
      \"id\": \"UC123\",
      \"contentDetails\": {
        \"relatedPlaylists\": {
          \"likes\": \"LL\",
          \"uploads\": \"UU123\"
        }
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, channel_decoder.channel_list_response_decoder())

  let assert [channel] = resp.items
  let assert Some(cd) = channel.content_details
  let assert Some(rp) = cd.related_playlists
  let assert Some("LL") = rp.likes
  let assert Some("UU123") = rp.uploads
}

pub fn decode_channel_with_pagination_test() {
  let body =
    "{
    \"nextPageToken\": \"CDIQAA\",
    \"prevPageToken\": \"CDIQAQ\",
    \"items\": []
  }"

  let assert Ok(resp) =
    json.parse(body, channel_decoder.channel_list_response_decoder())

  let assert Some("CDIQAA") = resp.next_page_token
  let assert Some("CDIQAQ") = resp.prev_page_token
}
