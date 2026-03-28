import gleetube/mime

pub fn detect_video_types_test() {
  let assert True = mime.detect("video.mp4") == "video/mp4"
  let assert True = mime.detect("movie.avi") == "video/x-msvideo"
  let assert True = mime.detect("clip.mov") == "video/quicktime"
  let assert True = mime.detect("stream.webm") == "video/webm"
}

pub fn detect_image_types_test() {
  let assert True = mime.detect("photo.jpg") == "image/jpeg"
  let assert True = mime.detect("photo.jpeg") == "image/jpeg"
  let assert True = mime.detect("icon.png") == "image/png"
  let assert True = mime.detect("anim.gif") == "image/gif"
}

pub fn detect_caption_types_test() {
  let assert True = mime.detect("sub.srt") == "text/plain"
  let assert True = mime.detect("sub.vtt") == "text/vtt"
}

pub fn detect_case_insensitive_test() {
  let assert True = mime.detect("VIDEO.MP4") == "video/mp4"
  let assert True = mime.detect("Photo.JPG") == "image/jpeg"
}

pub fn detect_unknown_test() {
  let assert True = mime.detect("file.xyz") == "application/octet-stream"
  let assert True = mime.detect("noext") == "application/octet-stream"
}
