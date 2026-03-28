import gleam/json
import gleetube/encoder/common_encoder as enc
import gleetube/model/channel.{
  type BrandingChannel, type ChannelBrandingSettings, type ChannelStatus,
}

/// Encode a ChannelStatus for update request body.
pub fn encode_status(s: ChannelStatus) -> json.Json {
  enc.fields([
    enc.optional_string("privacyStatus", s.privacy_status),
    enc.optional_bool("madeForKids", s.made_for_kids),
    enc.optional_bool("selfDeclaredMadeForKids", s.self_declared_made_for_kids),
  ])
}

/// Encode BrandingChannel settings.
pub fn encode_branding_channel(b: BrandingChannel) -> json.Json {
  enc.fields([
    enc.optional_string("title", b.title),
    enc.optional_string("description", b.description),
    enc.optional_string("keywords", b.keywords),
    enc.optional_string("unsubscribedTrailer", b.unsubscribed_trailer),
    enc.optional_string("defaultLanguage", b.default_language),
    enc.optional_string("country", b.country),
  ])
}

/// Encode ChannelBrandingSettings for update.
pub fn encode_branding_settings(bs: ChannelBrandingSettings) -> json.Json {
  enc.fields([
    enc.optional_object("channel", bs.channel, encode_branding_channel),
  ])
}
