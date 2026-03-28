import gleam/option.{type Option}
import gleetube/client.{type Client}
import gleetube/decoder/i18n_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/i18n.{type I18nRegionListResponse}
import gleetube/param

pub fn list(
  client: Client,
  hl hl: Option(String),
) -> Result(I18nRegionListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> param.optional_string("hl", hl)

  client.get(
    client,
    "i18nRegions",
    params,
    i18n_decoder.i18n_region_list_response_decoder(),
  )
}
