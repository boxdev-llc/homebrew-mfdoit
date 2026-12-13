class Mfdoit < Formula
  desc "High-efficiency personal task manager"
  homepage "https://github.com/boxdev-llc/mfdoit"
  version "1.24.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/boxdev-llc/homebrew-mfdoit/releases/download/mfdoit-cli-v1.24.0/mfdoit-v1.24.0-9dfb84b-darwin-arm64.tar.gz"
      sha256 "2aa0fb6c26fd35dbaa5baaf07883b3091c0769d7a5e0ea3a8a819ad9945bbbdc"
    elsif Hardware::CPU.intel?
      url "https://github.com/boxdev-llc/homebrew-mfdoit/releases/download/mfdoit-cli-v1.24.0/mfdoit-v1.24.0-9dfb84b-darwin-x64.tar.gz"
      sha256 "6a5d7843e0b50016fb165884118f9771b5b92808c7eaf290c46623119f19f787"
    end
  end

  def install
    libexec.install Dir["*"]
    mfdoit_bin = if File.exist?(libexec/"bin/mfdoit")
      libexec/"bin/mfdoit"
    else
      Dir["#{libexec}/*/bin/mfdoit"].first
    end
    bin.install_symlink mfdoit_bin
    bin.install_symlink mfdoit_bin => "mfd"
  end

  test do
    system "#{bin}/mfdoit", "--version"
    system "#{bin}/mfd", "--version"
  end
end
