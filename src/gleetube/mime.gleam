import gleam/list
import gleam/result
import gleam/string

/// Detect MIME type from a filename based on its extension.
/// Returns "application/octet-stream" for unknown extensions.
pub fn detect(filename: String) -> String {
  let lower = string.lowercase(filename)
  case get_extension(lower) {
    ".mp4" -> "video/mp4"
    ".avi" -> "video/x-msvideo"
    ".mov" -> "video/quicktime"
    ".wmv" -> "video/x-ms-wmv"
    ".flv" -> "video/x-flv"
    ".webm" -> "video/webm"
    ".mkv" -> "video/x-matroska"
    ".3gp" -> "video/3gpp"
    ".jpg" | ".jpeg" -> "image/jpeg"
    ".png" -> "image/png"
    ".gif" -> "image/gif"
    ".bmp" -> "image/bmp"
    ".webp" -> "image/webp"
    ".srt" -> "text/plain"
    ".vtt" -> "text/vtt"
    ".sbv" -> "text/plain"
    ".sub" -> "text/plain"
    ".json" -> "application/json"
    ".xml" -> "application/xml"
    _ -> "application/octet-stream"
  }
}

fn get_extension(filename: String) -> String {
  case string.split(filename, ".") {
    [_] -> ""
    parts -> "." <> { list.last(parts) |> result.unwrap("") }
  }
}
