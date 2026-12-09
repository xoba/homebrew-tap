cask "fb" do
  version "0.1.13"
  sha256 "b90bd4cae1672617282c7e076f72823238fb3ba252c6a1badbc15b40a9252b36"

  url "https://github.com/xoba/fb/releases/download/mac-v#{version}/fb-#{version}-arm64-notarized.zip"
  name "fb"
  desc "Local file browser and document viewer"
  homepage "https://github.com/xoba/fb"

  livecheck do
    skip "Updated through the signed macOS release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "fb.app"
  binary "#{appdir}/fb.app/Contents/Resources/bin/fb"
end
