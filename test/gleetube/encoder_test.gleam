import gleam/json
import gleam/option.{None, Some}
import gleam/string
import gleetube/encoder/caption_encoder
import gleetube/encoder/channel_encoder
import gleetube/encoder/channel_section_encoder
import gleetube/encoder/comment_encoder
import gleetube/encoder/comment_thread_encoder
import gleetube/encoder/playlist_encoder
import gleetube/encoder/playlist_item_encoder
import gleetube/encoder/subscription_encoder
import gleetube/encoder/video_encoder
import gleetube/model/caption
import gleetube/model/channel
import gleetube/model/channel_section
import gleetube/model/common
import gleetube/model/playlist
import gleetube/model/playlist_item
import gleetube/model/video

pub fn encode_video_snippet_test() {
  let snippet =
    video.VideoSnippet(
      published_at: None,
      channel_id: None,
      title: Some("Test Video"),
      description: Some("A test"),
      thumbnails: None,
      channel_title: None,
      tags: Some(["tag1", "tag2"]),
      category_id: Some("22"),
      live_broadcast_content: None,
      default_language: None,
      localized: None,
      default_audio_language: None,
    )
  let result = json.to_string(video_encoder.encode_snippet(snippet))
  let assert True = string.contains(result, "\"title\":\"Test Video\"")
  let assert True = string.contains(result, "\"categoryId\":\"22\"")
}

pub fn encode_video_status_test() {
  let status =
    video.VideoStatus(
      upload_status: None,
      failure_reason: None,
      rejection_reason: None,
      privacy_status: Some("private"),
      publish_at: None,
      license: None,
      embeddable: Some(True),
      public_stats_viewable: None,
      made_for_kids: Some(False),
      self_declared_made_for_kids: None,
    )
  let result = json.to_string(video_encoder.encode_status(status))
  let assert True = string.contains(result, "\"privacyStatus\":\"private\"")
  let assert True = string.contains(result, "\"embeddable\":true")
}

pub fn encode_playlist_snippet_test() {
  let snippet =
    playlist.PlaylistSnippet(
      published_at: None,
      channel_id: None,
      title: Some("My Playlist"),
      description: Some("Desc"),
      thumbnails: None,
      channel_title: None,
      default_language: None,
      localized: None,
    )
  let result = json.to_string(playlist_encoder.encode_snippet(snippet))
  let assert True = string.contains(result, "\"title\":\"My Playlist\"")
}

pub fn encode_playlist_item_snippet_test() {
  let snippet =
    playlist_item.PlaylistItemSnippet(
      published_at: None,
      channel_id: None,
      title: None,
      description: None,
      thumbnails: None,
      channel_title: None,
      playlist_id: Some("PL123"),
      position: Some(0),
      resource_id: Some(common.ResourceId(
        kind: Some("youtube#video"),
        video_id: Some("abc"),
        channel_id: None,
        playlist_id: None,
      )),
      video_owner_channel_title: None,
      video_owner_channel_id: None,
    )
  let result = json.to_string(playlist_item_encoder.encode_snippet(snippet))
  let assert True = string.contains(result, "\"playlistId\":\"PL123\"")
  let assert True = string.contains(result, "\"videoId\":\"abc\"")
}

pub fn encode_comment_snippet_test() {
  let result =
    json.to_string(comment_encoder.encode_snippet(
      text_original: "Great!",
      parent_id: "p123",
    ))
  let assert True = string.contains(result, "\"textOriginal\":\"Great!\"")
  let assert True = string.contains(result, "\"parentId\":\"p123\"")
}

pub fn encode_comment_thread_snippet_test() {
  let result =
    json.to_string(comment_thread_encoder.encode_snippet(
      video_id: "vid1",
      text_original: "Hello",
    ))
  let assert True = string.contains(result, "\"videoId\":\"vid1\"")
  let assert True = string.contains(result, "\"textOriginal\":\"Hello\"")
}

pub fn encode_subscription_snippet_test() {
  let result =
    json.to_string(subscription_encoder.encode_snippet(channel_id: "UC123"))
  let assert True = string.contains(result, "\"channelId\":\"UC123\"")
}

pub fn encode_caption_snippet_test() {
  let snippet =
    caption.CaptionSnippet(
      video_id: Some("v1"),
      last_updated: None,
      track_kind: None,
      language: Some("en"),
      name: Some("English"),
      audio_track_type: None,
      is_cc: None,
      is_large: None,
      is_easy_reader: None,
      is_draft: Some(False),
      is_auto_synced: None,
      status: None,
      failure_reason: None,
    )
  let result = json.to_string(caption_encoder.encode_snippet(snippet))
  let assert True = string.contains(result, "\"language\":\"en\"")
  let assert True = string.contains(result, "\"isDraft\":false")
}

pub fn encode_channel_section_snippet_test() {
  let snippet =
    channel_section.ChannelSectionSnippet(
      type_: Some("singlePlaylist"),
      channel_id: None,
      title: Some("Fav"),
      position: Some(0),
    )
  let result = json.to_string(channel_section_encoder.encode_snippet(snippet))
  let assert True = string.contains(result, "\"type\":\"singlePlaylist\"")
}

pub fn encode_channel_status_test() {
  let status =
    channel.ChannelStatus(
      privacy_status: Some("public"),
      is_linked: None,
      long_uploads_status: None,
      made_for_kids: Some(False),
      self_declared_made_for_kids: None,
    )
  let result = json.to_string(channel_encoder.encode_status(status))
  let assert True = string.contains(result, "\"privacyStatus\":\"public\"")
}
