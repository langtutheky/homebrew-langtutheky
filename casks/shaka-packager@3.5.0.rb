cask "shaka-packager@3.5.0" do
  version "3.5.0"
  
  arch arm: "osx-arm64", intel: "osx-x64"
  url "https://registry.npmjs.org/shaka-packager/-/shaka-packager-#{version}.tgz"
  sha256 "4fdd1ee09505ca9d3207250669be1400ca6cc1151cbdd08659b4ec1afd8b18e6"

  name "Shaka Packager #{version}"
  desc "Media packaging SDK for DASH and HLS delivery"
  homepage "https://github.com/shaka-project/shaka-packager"

  binary "package/bin/packager-#{arch}", target: "packager"

  postflight do
    system_command "xattr", args: ["-d", "com.apple.quarantine", "#{staged_path}/package/bin/packager-#{arch}"]
  end
end