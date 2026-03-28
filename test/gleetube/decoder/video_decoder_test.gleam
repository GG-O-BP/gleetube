import gleam/json
import gleam/option.{None, Some}
import gleetube/decoder/video_decoder

pub fn decode_video_list_response_test() {
  let body =
    "{
    \"kind\": \"youtube#videoListResponse\",
    \"etag\": \"abc\",
    \"pageInfo\": {\"totalResults\": 1, \"resultsPerPage\": 5},
    \"items\": [{
      \"kind\": \"youtube#video\",
      \"id\": \"dQw4w9WgXcQ\",
      \"snippet\": {
        \"publishedAt\": \"2009-10-25T06:57:33Z\",
        \"channelId\": \"UCuAXFkgsw1L7xaCfnd5JJOw\",
        \"title\": \"Never Gonna Give You Up\",
        \"description\": \"Official music video\",
        \"channelTitle\": \"Rick Astley\",
        \"tags\": [\"rick\", \"astley\"],
        \"categoryId\": \"10\",
        \"liveBroadcastContent\": \"none\"
      },
      \"contentDetails\": {
        \"duration\": \"PT3M33S\",
        \"dimension\": \"2d\",
        \"definition\": \"hd\",
        \"caption\": \"true\",
        \"licensedContent\": true,
        \"projection\": \"rectangular\"
      },
      \"statistics\": {
        \"viewCount\": \"1500000000\",
        \"likeCount\": \"15000000\",
        \"commentCount\": \"3000000\"
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, video_decoder.video_list_response_decoder())
  let assert Some("youtube#videoListResponse") = resp.kind
  let assert [video] = resp.items
  let assert Some("dQw4w9WgXcQ") = video.id

  let assert Some(snippet) = video.snippet
  let assert Some("Never Gonna Give You Up") = snippet.title
  let assert Some(["rick", "astley"]) = snippet.tags
  let assert Some("10") = snippet.category_id

  let assert Some(cd) = video.content_details
  let assert Some("PT3M33S") = cd.duration
  let assert Some("hd") = cd.definition
  let assert Some(True) = cd.licensed_content

  let assert Some(stats) = video.statistics
  let assert Some("1500000000") = stats.view_count
  let assert Some("15000000") = stats.like_count
}

pub fn decode_video_get_rating_response_test() {
  let body =
    "{
    \"kind\": \"youtube#videoGetRatingResponse\",
    \"items\": [{\"videoId\": \"abc\", \"rating\": \"like\"}]
  }"

  let assert Ok(resp) =
    json.parse(body, video_decoder.video_get_rating_response_decoder())
  let assert [item] = resp.items
  let assert Some("abc") = item.video_id
  let assert Some("like") = item.rating
}

pub fn decode_minimal_video_test() {
  let body = "{\"items\": []}"
  let assert Ok(resp) =
    json.parse(body, video_decoder.video_list_response_decoder())
  let assert [] = resp.items
  let assert None = resp.kind
}
