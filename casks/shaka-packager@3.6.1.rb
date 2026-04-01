cask "shaka-packager@3.6.1" do
  version "3.6.1"
  
  arch arm: "osx-arm64", intel: "osx-x64"
  url "https://registry.npmjs.org/shaka-packager/-/shaka-packager-#{version}.tgz"
  sha256 "33c015856c5ddfcf7e025de3bc2eabadda7f3dbfefefc44d91a532924d876da9"

  name "Shaka Packager #{version}"
  desc "Media packaging SDK for DASH and HLS delivery"
  homepage "https://github.com/shaka-project/shaka-packager"

  binary "package/bin/packager-#{arch}", target: "packager"

  postflight do
    system_command "xattr", args: ["-d", "com.apple.quarantine", "#{staged_path}/package/bin/packager-#{arch}"]
  end
end