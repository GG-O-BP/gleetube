import gleam/json
import gleam/option.{Some}
import gleetube/decoder/activity_decoder
import gleetube/decoder/caption_decoder
import gleetube/decoder/channel_section_decoder
import gleetube/decoder/i18n_decoder
import gleetube/decoder/member_decoder
import gleetube/decoder/memberships_level_decoder
import gleetube/decoder/video_abuse_report_reason_decoder
import gleetube/decoder/video_category_decoder

pub fn decode_activity_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"act1\", \"snippet\": {\"type\": \"upload\", \"title\": \"New Video\"}, \"contentDetails\": {\"upload\": {\"videoId\": \"vid1\"}}}]}"
  let assert Ok(resp) =
    json.parse(body, activity_decoder.activity_list_response_decoder())
  let assert [act] = resp.items
  let assert Some(snippet) = act.snippet
  let assert Some("upload") = snippet.type_
  let assert Some(cd) = act.content_details
  let assert Some(upload) = cd.upload
  let assert Some("vid1") = upload.video_id
}

pub fn decode_i18n_language_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"en\", \"snippet\": {\"hl\": \"en\", \"name\": \"English\"}}]}"
  let assert Ok(resp) =
    json.parse(body, i18n_decoder.i18n_language_list_response_decoder())
  let assert [lang] = resp.items
  let assert Some("en") = lang.id
  let assert Some(snippet) = lang.snippet
  let assert Some("English") = snippet.name
}

pub fn decode_i18n_region_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"US\", \"snippet\": {\"gl\": \"US\", \"name\": \"United States\"}}]}"
  let assert Ok(resp) =
    json.parse(body, i18n_decoder.i18n_region_list_response_decoder())
  let assert [region] = resp.items
  let assert Some("US") = region.id
  let assert Some(snippet) = region.snippet
  let assert Some("United States") = snippet.name
}

pub fn decode_video_category_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"10\", \"snippet\": {\"channelId\": \"UCBR8-60-B28hp2BmDPdntcQ\", \"title\": \"Music\", \"assignable\": true}}]}"
  let assert Ok(resp) =
    json.parse(
      body,
      video_category_decoder.video_category_list_response_decoder(),
    )
  let assert [cat] = resp.items
  let assert Some("10") = cat.id
  let assert Some(snippet) = cat.snippet
  let assert Some("Music") = snippet.title
  let assert Some(True) = snippet.assignable
}

pub fn decode_video_abuse_report_reason_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"S\", \"snippet\": {\"label\": \"Spam or misleading\"}}]}"
  let assert Ok(resp) =
    json.parse(
      body,
      video_abuse_report_reason_decoder.video_abuse_report_reason_list_response_decoder(),
    )
  let assert [reason] = resp.items
  let assert Some("S") = reason.id
  let assert Some(snippet) = reason.snippet
  let assert Some("Spam or misleading") = snippet.label
}

pub fn decode_member_list_response_test() {
  let body =
    "{\"items\": [{\"snippet\": {\"creatorChannelId\": \"UC123\", \"memberDetails\": {\"channelId\": \"UC456\", \"displayName\": \"Fan1\"}}}]}"
  let assert Ok(resp) =
    json.parse(body, member_decoder.member_list_response_decoder())
  let assert [m] = resp.items
  let assert Some(snippet) = m.snippet
  let assert Some("UC123") = snippet.creator_channel_id
  let assert Some(details) = snippet.member_details
  let assert Some("Fan1") = details.display_name
}

pub fn decode_memberships_level_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"level1\", \"snippet\": {\"creatorChannelId\": \"UC123\", \"levelDetails\": {\"displayName\": \"Bronze\"}}}]}"
  let assert Ok(resp) =
    json.parse(
      body,
      memberships_level_decoder.memberships_level_list_response_decoder(),
    )
  let assert [level] = resp.items
  let assert Some("level1") = level.id
  let assert Some(snippet) = level.snippet
  let assert Some(details) = snippet.level_details
  let assert Some("Bronze") = details.display_name
}

pub fn decode_channel_section_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"sec1\", \"snippet\": {\"type\": \"singlePlaylist\", \"title\": \"Favorites\", \"position\": 0}, \"contentDetails\": {\"playlists\": [\"PL1\", \"PL2\"]}}]}"
  let assert Ok(resp) =
    json.parse(
      body,
      channel_section_decoder.channel_section_list_response_decoder(),
    )
  let assert [sec] = resp.items
  let assert Some(snippet) = sec.snippet
  let assert Some("singlePlaylist") = snippet.type_
  let assert Some(cd) = sec.content_details
  let assert Some(["PL1", "PL2"]) = cd.playlists
}

pub fn decode_caption_list_response_test() {
  let body =
    "{\"items\": [{\"id\": \"cap1\", \"snippet\": {\"videoId\": \"vid1\", \"language\": \"en\", \"name\": \"English\", \"trackKind\": \"standard\", \"isCC\": false, \"isDraft\": false, \"status\": \"serving\"}}]}"
  let assert Ok(resp) =
    json.parse(body, caption_decoder.caption_list_response_decoder())
  let assert [cap] = resp.items
  let assert Some("cap1") = cap.id
  let assert Some(snippet) = cap.snippet
  let assert Some("en") = snippet.language
  let assert Some("serving") = snippet.status
  let assert Some(False) = snippet.is_cc
}
