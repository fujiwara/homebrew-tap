class Maprobe < Formula
  desc 'Mackerel external probe agent'
  version '0.10.4'
  homepage 'https://github.com/fujiwara/maprobe'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/maprobe/releases/download/v0.10.4/maprobe_0.10.4_darwin_arm64.tar.gz'
      sha256 '6c671729ae1c2cb81794fcb2d88309f51b35541accd9af4fcb71c6b39201eb2d'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/maprobe/releases/download/v0.10.4/maprobe_0.10.4_darwin_amd64.tar.gz'
      sha256 'ca6a9294e2ea8b7384c1994b85b7cf695c4010f57871b9e9df6985fda740766c'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/maprobe/releases/download/v0.10.4/maprobe_0.10.4_linux_arm64.tar.gz'
      sha256 'cb5e02088c37932e59f6b0c27b58125eff6001c95fbee7ae0664e70d641dffb2'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/maprobe/releases/download/v0.10.4/maprobe_0.10.4_linux_amd64.tar.gz'
      sha256 '5711626bc05bbac8ac8067fec4771b1a1187c8d6ad58dbc34418db739bbb7f10'
    end
  end

  head do
    url 'https://github.com/fujiwara/maprobe.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'maprobe'
  end

  test do
    system "#{bin}/maprobe", '-h'
  end
end
