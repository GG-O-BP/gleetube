import gleam/dynamic/decode
import gleam/option
import gleetube/model/i18n.{
  type I18nLanguage, type I18nLanguageListResponse, type I18nLanguageSnippet,
  type I18nRegion, type I18nRegionListResponse, type I18nRegionSnippet,
}

pub fn i18n_language_list_response_decoder() -> decode.Decoder(
  I18nLanguageListResponse,
) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(i18n_language_decoder()),
  )
  decode.success(i18n.I18nLanguageListResponse(kind:, etag:, items:))
}

pub fn i18n_language_decoder() -> decode.Decoder(I18nLanguage) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use id <- decode.optional_field(
    "id",
    option.None,
    decode.optional(decode.string),
  )
  use snippet <- decode.optional_field(
    "snippet",
    option.None,
    decode.optional(i18n_language_snippet_decoder()),
  )
  decode.success(i18n.I18nLanguage(kind:, etag:, id:, snippet:))
}

fn i18n_language_snippet_decoder() -> decode.Decoder(I18nLanguageSnippet) {
  use hl <- decode.optional_field(
    "hl",
    option.None,
    decode.optional(decode.string),
  )
  use name <- decode.optional_field(
    "name",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(i18n.I18nLanguageSnippet(hl:, name:))
}

pub fn i18n_region_list_response_decoder() -> decode.Decoder(
  I18nRegionListResponse,
) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(i18n_region_decoder()),
  )
  decode.success(i18n.I18nRegionListResponse(kind:, etag:, items:))
}

pub fn i18n_region_decoder() -> decode.Decoder(I18nRegion) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use id <- decode.optional_field(
    "id",
    option.None,
    decode.optional(decode.string),
  )
  use snippet <- decode.optional_field(
    "snippet",
    option.None,
    decode.optional(i18n_region_snippet_decoder()),
  )
  decode.success(i18n.I18nRegion(kind:, etag:, id:, snippet:))
}

fn i18n_region_snippet_decoder() -> decode.Decoder(I18nRegionSnippet) {
  use gl <- decode.optional_field(
    "gl",
    option.None,
    decode.optional(decode.string),
  )
  use name <- decode.optional_field(
    "name",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(i18n.I18nRegionSnippet(gl:, name:))
}
