import gleam/json
import gleam/option.{Some}
import gleetube/decoder/comment_decoder
import gleetube/decoder/comment_thread_decoder

pub fn decode_comment_list_response_test() {
  let body =
    "{
    \"items\": [{
      \"kind\": \"youtube#comment\",
      \"id\": \"comment123\",
      \"snippet\": {
        \"authorDisplayName\": \"User1\",
        \"textDisplay\": \"Great video!\",
        \"likeCount\": 42,
        \"publishedAt\": \"2024-01-01T00:00:00Z\"
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, comment_decoder.comment_list_response_decoder())
  let assert [comment] = resp.items
  let assert Some("comment123") = comment.id
  let assert Some(snippet) = comment.snippet
  let assert Some("User1") = snippet.author_display_name
  let assert Some("Great video!") = snippet.text_display
  let assert Some(42) = snippet.like_count
}

pub fn decode_comment_thread_list_response_test() {
  let body =
    "{
    \"items\": [{
      \"kind\": \"youtube#commentThread\",
      \"id\": \"thread123\",
      \"snippet\": {
        \"videoId\": \"vid123\",
        \"canReply\": true,
        \"totalReplyCount\": 5,
        \"isPublic\": true
      },
      \"replies\": {
        \"comments\": [{
          \"id\": \"reply1\",
          \"snippet\": {\"textDisplay\": \"Reply text\"}
        }]
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(
      body,
      comment_thread_decoder.comment_thread_list_response_decoder(),
    )
  let assert [thread] = resp.items
  let assert Some(snippet) = thread.snippet
  let assert Some("vid123") = snippet.video_id
  let assert Some(5) = snippet.total_reply_count
  let assert Some(replies) = thread.replies
  let assert [reply] = replies.comments
  let assert Some("reply1") = reply.id
}
