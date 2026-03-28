import gleam/option.{type Option}

/// I18n language snippet.
pub type I18nLanguageSnippet {
  I18nLanguageSnippet(hl: Option(String), name: Option(String))
}

/// A YouTube i18n language resource.
pub type I18nLanguage {
  I18nLanguage(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(I18nLanguageSnippet),
  )
}

/// Response from i18nLanguages.list API call.
pub type I18nLanguageListResponse {
  I18nLanguageListResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(I18nLanguage),
  )
}

/// I18n region snippet.
pub type I18nRegionSnippet {
  I18nRegionSnippet(gl: Option(String), name: Option(String))
}

/// A YouTube i18n region resource.
pub type I18nRegion {
  I18nRegion(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(I18nRegionSnippet),
  )
}

/// Response from i18nRegions.list API call.
pub type I18nRegionListResponse {
  I18nRegionListResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(I18nRegion),
  )
}
