import gleam/option.{type Option}

/// Video abuse report reason snippet.
pub type VideoAbuseReportReasonSnippet {
  VideoAbuseReportReasonSnippet(
    label: Option(String),
    secondary_reasons: Option(List(VideoAbuseReportSecondaryReason)),
  )
}

/// Secondary reason within an abuse report reason.
pub type VideoAbuseReportSecondaryReason {
  VideoAbuseReportSecondaryReason(id: Option(String), label: Option(String))
}

/// A YouTube video abuse report reason resource.
pub type VideoAbuseReportReason {
  VideoAbuseReportReason(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(VideoAbuseReportReasonSnippet),
  )
}

/// Response from videoAbuseReportReasons.list API call.
pub type VideoAbuseReportReasonListResponse {
  VideoAbuseReportReasonListResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(VideoAbuseReportReason),
  )
}
