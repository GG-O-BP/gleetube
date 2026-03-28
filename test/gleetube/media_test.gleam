import gleam/bit_array
import gleetube/media

pub fn new_media_test() {
  let data = bit_array.from_string("hello world")
  let m = media.new(data, "text/plain")
  let assert True = media.size(m) == 11
  let assert True = m.mimetype == "text/plain"
  let assert True = m.chunk_size == media.default_chunk_size
}

pub fn from_string_test() {
  let m = media.from_string("caption content", "text/plain")
  let assert True = media.size(m) == 15
}

pub fn with_chunk_size_test() {
  let m =
    media.new(<<1, 2, 3>>, "application/octet-stream")
    |> media.with_chunk_size(1024)
  let assert True = m.chunk_size == 1024
}

pub fn get_chunk_test() {
  let data = bit_array.from_string("abcdefghij")
  let m = media.new(data, "text/plain") |> media.with_chunk_size(4)

  let chunk1 = media.get_chunk(m, 0)
  let assert True = bit_array.byte_size(chunk1) == 4

  let chunk2 = media.get_chunk(m, 4)
  let assert True = bit_array.byte_size(chunk2) == 4

  let chunk3 = media.get_chunk(m, 8)
  let assert True = bit_array.byte_size(chunk3) == 2

  let chunk4 = media.get_chunk(m, 10)
  let assert True = bit_array.byte_size(chunk4) == 0
}

pub fn progress_test() {
  let p = media.MediaUploadProgress(bytes_sent: 50, total_size: 100)
  let assert True = media.progress(p) == 0.5

  let p2 = media.MediaUploadProgress(bytes_sent: 0, total_size: 100)
  let assert True = media.progress(p2) == 0.0

  let p3 = media.MediaUploadProgress(bytes_sent: 100, total_size: 100)
  let assert True = media.progress(p3) == 1.0

  let p4 = media.MediaUploadProgress(bytes_sent: 0, total_size: 0)
  let assert True = media.progress(p4) == 0.0
}
