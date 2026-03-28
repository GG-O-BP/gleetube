import gleam/option.{type Option}
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/video_category_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/video_category.{type VideoCategoryListResponse}
import gleetube/param

pub type VideoCategoryFilter {
  ById(ids: List(String))
  ByRegionCode(region_code: String)
}

pub fn list(
  client: Client,
  filter filter: VideoCategoryFilter,
  hl hl: Option(String),
) -> Result(VideoCategoryListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> apply_filter(filter)
    |> param.optional_string("hl", hl)

  client.get(
    client,
    "videoCategories",
    params,
    video_category_decoder.video_category_list_response_decoder(),
  )
}

fn apply_filter(
  params: List(#(String, String)),
  f: VideoCategoryFilter,
) -> List(#(String, String)) {
  case f {
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    ByRegionCode(rc) -> param.required(params, "regionCode", rc)
  }
}
