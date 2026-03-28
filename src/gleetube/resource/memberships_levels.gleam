import gleetube/client.{type Client}
import gleetube/decoder/memberships_level_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/memberships_level.{type MembershipsLevelListResponse}

pub fn list(
  client: Client,
) -> Result(MembershipsLevelListResponse, GleeTubeError) {
  let params = [#("part", "id,snippet")]

  client.get(
    client,
    "membershipsLevels",
    params,
    memberships_level_decoder.memberships_level_list_response_decoder(),
  )
}
