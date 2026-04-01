cask "shaka-packager" do
  version "3.7.1"
  
  arch arm: "osx-arm64", intel: "osx-x64"
  url "https://registry.npmjs.org/shaka-packager/-/shaka-packager-#{version}.tgz"
  sha256 "fa4f848141d48bb5519812419855d5a41a555a21e869297870b24a2cbca7c326"

  # This block allows 'brew livecheck' to find new versions automatically
  livecheck do
    url "https://registry.npmjs.org/shaka-packager/latest"
    strategy :json do |json|
      json["version"]
    end
  end
  
  name "Shaka Packager #{version}"
  desc "Media packaging SDK for DASH and HLS delivery"
  homepage "https://github.com/shaka-project/shaka-packager"

  binary "package/bin/packager-#{arch}", target: "packager"

  postflight do
    system_command "xattr", args: ["-d", "com.apple.quarantine", "#{staged_path}/package/bin/packager-#{arch}"]
  end
end