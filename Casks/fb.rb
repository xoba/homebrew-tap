cask "fb" do
  version "0.1.14"
  sha256 "d44c58451400cc2eea76e7b9c0a81f170e3b471317934c243cfb7e49968f64ff"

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
