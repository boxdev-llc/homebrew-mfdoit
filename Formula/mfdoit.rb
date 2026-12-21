class Mfdoit < Formula
  desc "High-efficiency personal task manager"
  homepage "https://github.com/boxdev-llc/mfdoit"
  version "1.25.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/boxdev-llc/homebrew-mfdoit/releases/download/mfdoit-cli-v1.25.0/mfdoit-v1.25.0-606de58-darwin-arm64.tar.gz"
      sha256 "905a8707c3a5b6d9d123beb35cd1f599e5735c7e1c4603c813b5d68320504269"
    elsif Hardware::CPU.intel?
      url "https://github.com/boxdev-llc/homebrew-mfdoit/releases/download/mfdoit-cli-v1.25.0/mfdoit-v1.25.0-606de58-darwin-x64.tar.gz"
      sha256 "82bd61ce84f39b570da43de1aa47def4cfb34c66f7ffab4d9357b1dba5f18fc1"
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
