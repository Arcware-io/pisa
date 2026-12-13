class Pisa < Formula
  desc "Generates a running Spring Boot or Hono project from spec files"
  homepage "https://github.com/Arcware-io/pisa"
  version "0.19.0"

  on_macos do
    on_arm do
      url "https://github.com/Arcware-io/pisa/releases/download/v0.19.0/pisa-darwin-arm64"
      sha256 "fc3eb27cf30eb28f6b57e3dd692dcb5914a635679b2bef67e9cf83f467190523"
    end
    on_intel do
      url "https://github.com/Arcware-io/pisa/releases/download/v0.19.0/pisa-darwin-x64"
      sha256 "c96cc509ea249c27ba67e07ff39d489f8512a18695107ddab186f82960f58975"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/Arcware-io/pisa/releases/download/v0.19.0/pisa-linux-arm64"
      sha256 "2b31c5de9b79190e30be605cb7cb7c5d118fe15f01a2e001d95c445f782ac1ef"
    end
    on_intel do
      url "https://github.com/Arcware-io/pisa/releases/download/v0.19.0/pisa-linux-x64"
      sha256 "0145fc6e0fa50c77b647c9bd84a5698a5d231f80dd6bcdc0fe9345a9681b9d6c"
    end
  end

  def install
    bin.install Dir["pisa-*"].first => "pisa"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pisa --version")
  end
end
