cask "consortium-viewer" do
  version "0.3.0"

  on_macos do
    sha256 "aae1a79c2c60ff7370e2400a704b4d073c38fda1fdb362e11d8fd8b9e38923f8"
    url "https://github.com/the-fabri/consortium-viewer/releases/download/v#{version}/consortium-viewer-#{version}-macos-universal.dmg"

    app "consortium-viewer.app", target: "Consortium Viewer.app"
    binary "#{appdir}/Consortium Viewer.app/Contents/MacOS/consortium-viewer"
  end

  on_linux do
    arch arm: "arm64", intel: "amd64"
    sha256 arm64_linux:  "51d16419a1a9b3be27845f2030f934979a1bddaac2d273eab946c5cb6f210403",
           x86_64_linux: "1bec9eae4980b2fa947198f4288cb7f7ad051d4fbd7dd99827188d1c476da7dd"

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
