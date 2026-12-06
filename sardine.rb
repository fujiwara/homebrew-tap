class Sardine < Formula
  desc 'Mackerel plugin metrics aggregator with CloudWatch.'
  version '0.4.0'
  homepage 'https://github.com/fujiwara/sardine'
  license 'Apache-2.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/sardine/releases/download/v0.4.0/sardine_0.4.0_darwin_arm64.tar.gz'
      sha256 'b3e0fb5fe3fae943fad1af0e5fd33c0e81fa7009fab265441a4dcf71c0d2ce51'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/sardine/releases/download/v0.4.0/sardine_0.4.0_darwin_amd64.tar.gz'
      sha256 '16fec4dcd68d05eb101c428bea17069ccebae3228c97d9c1590a0992633fd93c'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/sardine/releases/download/v0.4.0/sardine_0.4.0_linux_arm64.tar.gz'
      sha256 '86415bb8c0f7671e9cb63f3c8855d55e4ab90a561968a2e5e103ed868591601a'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/sardine/releases/download/v0.4.0/sardine_0.4.0_linux_amd64.tar.gz'
      sha256 '758a42fdaedd0661868816e22928c26fc78bc76098b116de428053147dcf2699'
    end
  end

  head do
    url 'https://github.com/fujiwara/sardine.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'sardine'
  end

  test do
    system "#{bin}/sardine", '-h'
  end
end
