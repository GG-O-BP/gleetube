import gleam/json
import gleam/option.{Some}
import gleetube/decoder/subscription_decoder

pub fn decode_subscription_list_response_test() {
  let body =
    "{
    \"items\": [{
      \"kind\": \"youtube#subscription\",
      \"id\": \"sub123\",
      \"snippet\": {
        \"title\": \"Tech Channel\",
        \"channelId\": \"UC_subscriber\",
        \"resourceId\": {
          \"kind\": \"youtube#channel\",
          \"channelId\": \"UC_subscribed_to\"
        }
      },
      \"contentDetails\": {
        \"totalItemCount\": 500,
        \"newItemCount\": 3,
        \"activityType\": \"all\"
      }
    }]
  }"

  let assert Ok(resp) =
    json.parse(body, subscription_decoder.subscription_list_response_decoder())
  let assert [sub] = resp.items
  let assert Some("sub123") = sub.id
  let assert Some(snippet) = sub.snippet
  let assert Some("Tech Channel") = snippet.title
  let assert Some(rid) = snippet.resource_id
  let assert Some("UC_subscribed_to") = rid.channel_id
  let assert Some(cd) = sub.content_details
  let assert Some(500) = cd.total_item_count
  let assert Some(3) = cd.new_item_count
}
