class MawsCli < Formula
  desc 'A multiplexing wrapper for aws cli.'
  version '0.0.4'
  homepage 'https://github.com/fujiwara/maws-cli'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/maws-cli/releases/download/v0.0.4/maws-cli_0.0.4_darwin_arm64.tar.gz'
      sha256 '2ff855aaabda28bcbbc03659336273841fdec46feee041ba71bac282b6489bd3'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/maws-cli/releases/download/v0.0.4/maws-cli_0.0.4_darwin_amd64.tar.gz'
      sha256 'f2aa8f6f575b156a014d838a7edaa99124ca0b4d40e7af8af2f015da7c0305d8'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/maws-cli/releases/download/v0.0.4/maws-cli_0.0.4_linux_arm64.tar.gz'
      sha256 '0e4726eec5e78ddf4386b4952d4e63d848b5f1116bf08868efd9ed623c052971'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/maws-cli/releases/download/v0.0.4/maws-cli_0.0.4_linux_amd64.tar.gz'
      sha256 'a771be53fa0a17713b55e7393a1d3e0edb7ca79c08fc1181042d1c1294a584a5'
    end
  end

  head do
    url 'https://github.com/fujiwara/maws-cli.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'maws'
  end

  test do
    system "#{bin}/maws", '-h'
  end
end
