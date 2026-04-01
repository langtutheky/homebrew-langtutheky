cask "shaka-packager@3.6.0" do
  version "3.6.0"
  
  arch arm: "osx-arm64", intel: "osx-x64"
  url "https://registry.npmjs.org/shaka-packager/-/shaka-packager-#{version}.tgz"
  sha256 "d16f0370d1ce73faca6861585d8398785d5a05add9f68afc99c21d2c63b8772a"

  name "Shaka Packager #{version}"
  desc "Media packaging SDK for DASH and HLS delivery"
  homepage "https://github.com/shaka-project/shaka-packager"

  binary "package/bin/packager-#{arch}", target: "packager"

  postflight do
    system_command "xattr", args: ["-d", "com.apple.quarantine", "#{staged_path}/package/bin/packager-#{arch}"]
  end
end