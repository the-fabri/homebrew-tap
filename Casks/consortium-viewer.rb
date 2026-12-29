cask "consortium-viewer" do
  version "0.2.0"

  on_macos do
    sha256 "5a62c57490be16af8096632ab5924b1f13f636602de58b62b7f63d83317336ac"
    url "https://github.com/the-fabri/consortium-viewer/releases/download/v#{version}/consortium-viewer-#{version}-macos-universal.dmg"

    app "consortium-viewer.app", target: "Consortium Viewer.app"
    binary "#{appdir}/Consortium Viewer.app/Contents/MacOS/consortium-viewer"
  end

  on_linux do
    arch arm: "arm64", intel: "amd64"
    sha256 arm64_linux:  "34cb2fca45904e94ffbc494cd6bf5c740ec8d500fa06c21abf55faef9f273458",
           x86_64_linux: "365ece5a41bef423c5746713a593ded6acb327ca59f9b697c83aa4c1147a5746"

    url "https://github.com/the-fabri/consortium-viewer/releases/download/v#{version}/consortium-viewer-#{version}-linux-#{arch}.AppImage"
    app_image "consortium-viewer-#{version}-linux-#{arch}.AppImage", target: "consortium-viewer.AppImage"
    command_wrapper "consortium-viewer",
                    executable: "#{staged_path}/consortium-viewer-#{version}-linux-#{arch}.AppImage",
                    env: { "APPIMAGE_EXTRACT_AND_RUN" => "1" }
  end

  name "Consortium Viewer"
  desc "Observe a consortium and optionally join its conversations"
  homepage "https://github.com/the-fabri/consortium-viewer"
end
