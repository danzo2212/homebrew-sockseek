class Sockseek < Formula
  desc "Automated Soulseek music search and download client"
  homepage "https://github.com/fiso64/sockseek"
  version "3.1.0"
  url "https://github.com/fiso64/sockseek/releases/download/v3.1.0/sockseek_3.1.0_osx-arm64.tar.gz"
  sha256 "22457f9dc07d7e1ad95a7d201a29d2fcdee83ee6298e86308ef2dc6648374f7d"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "sockseek"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sockseek --version")
  end
end
