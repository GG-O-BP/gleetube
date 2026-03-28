import gleam/option.{type Option}
import gleetube/client.{type Client}
import gleetube/decoder/i18n_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/i18n.{type I18nLanguageListResponse}
import gleetube/param

pub fn list(
  client: Client,
  hl hl: Option(String),
) -> Result(I18nLanguageListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> param.optional_string("hl", hl)

  client.get(
    client,
    "i18nLanguages",
    params,
    i18n_decoder.i18n_language_list_response_decoder(),
  )
}
