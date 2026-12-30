cask "fb" do
  version "0.1.17"
  sha256 "b5139d9f227d4d9d7eab4f5928f87d30c0601bd8e233f49bc98c2fb4985dc9be"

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
