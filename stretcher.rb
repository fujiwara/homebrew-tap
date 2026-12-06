class Stretcher < Formula
  desc 'Deployment tool with consul/serf event notification.'
  version '1.1.0'
  homepage 'https://github.com/fujiwara/stretcher'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/stretcher/releases/download/v1.1.0/stretcher-v1.1.0-darwin-arm64.zip'
      sha256 'baf627b71c2f34c20698195bcbd635a3c0145def1a99573c6f8e1b7b52a3ef18'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/stretcher/releases/download/v1.1.0/stretcher-v1.1.0-darwin-amd64.zip'
      sha256 '1820d440ef7dda55b6fdd97f699ec7a8f0aff5e9c782d806e7602f780752de67'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/stretcher/releases/download/v1.1.0/stretcher-v1.1.0-linux-arm64.zip'
      sha256 '84e141f058a4802784d4c87d998c02369eb01f268a06f6d386e2ab5d6bb5fac8'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/stretcher/releases/download/v1.1.0/stretcher-v1.1.0-linux-amd64.zip'
      sha256 '1506412d1974a6652cb11c601d0566f6063ab39a51bbb0cf0dd687318accd3c0'
    end
  end

  head do
    url 'https://github.com/fujiwara/stretcher.git'
    depends_on 'go' => :build
  end

  def install
    # The release archive contains a single binary named stretcher-v<version>-<os>-<arch>.
    bin.install Dir['stretcher-v*'].first => 'stretcher'
  end

  test do
    system "#{bin}/stretcher", '-h'
  end
end
