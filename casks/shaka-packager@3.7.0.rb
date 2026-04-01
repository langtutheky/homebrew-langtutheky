cask "shaka-packager@3.7.0" do
  version "3.7.0"
  
  arch arm: "osx-arm64", intel: "osx-x64"
  url "https://registry.npmjs.org/shaka-packager/-/shaka-packager-#{version}.tgz"
  sha256 "0bcc0255f052d6788f594eef5764bcbce246e9b35fda29b560a4e2cbde9d13a3"

  name "Shaka Packager #{version}"
  desc "Media packaging SDK for DASH and HLS delivery"
  homepage "https://github.com/shaka-project/shaka-packager"

  binary "package/bin/packager-#{arch}", target: "packager"

  postflight do
    system_command "xattr", args: ["-d", "com.apple.quarantine", "#{staged_path}/package/bin/packager-#{arch}"]
  end
end