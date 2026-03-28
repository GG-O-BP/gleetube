import gleam/option.{type Option}
import gleetube/client.{type Client}
import gleetube/decoder/video_abuse_report_reason_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/video_abuse_report_reason.{
  type VideoAbuseReportReasonListResponse,
}
import gleetube/param

pub fn list(
  client: Client,
  hl hl: Option(String),
) -> Result(VideoAbuseReportReasonListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", "id,snippet")
    |> param.optional_string("hl", hl)

  client.get(
    client,
    "videoAbuseReportReasons",
    params,
    video_abuse_report_reason_decoder.video_abuse_report_reason_list_response_decoder(),
  )
}
