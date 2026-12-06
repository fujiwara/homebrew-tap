class CloudwatchToMackerel < Formula
  desc 'Copy metrics from Amazon CloudWatch to Mackerel.'
  version '0.1.2'
  homepage 'https://github.com/fujiwara/cloudwatch-to-mackerel'
  license 'Apache-2.0'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/cloudwatch-to-mackerel/releases/download/v0.1.2/cloudwatch-to-mackerel_v0.1.2_darwin_arm64.tar.gz'
      sha256 '41f34f98fb10f364f2893ff4715052aba29bc4882366ba7c745f651eb4dce1e3'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/cloudwatch-to-mackerel/releases/download/v0.1.2/cloudwatch-to-mackerel_v0.1.2_darwin_amd64.tar.gz'
      sha256 'bd8627db23659bfb7dc48621d8fe550633416e5d899ce66568fa073750506822'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/cloudwatch-to-mackerel/releases/download/v0.1.2/cloudwatch-to-mackerel_v0.1.2_linux_arm64.tar.gz'
      sha256 'ce0515180f35387445160a616bf8e6fab4b145d47e66c4af07c3e94c5bc1652b'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/cloudwatch-to-mackerel/releases/download/v0.1.2/cloudwatch-to-mackerel_v0.1.2_linux_amd64.tar.gz'
      sha256 '98498f3d749f535113a64a465c9b7ac2bb833f319307a3ded2c79b06e6276c49'
    end
  end

  head do
    url 'https://github.com/fujiwara/cloudwatch-to-mackerel.git'
    depends_on 'go' => :build
  end

  def install
    bin.install 'cw2mkr'
  end

  test do
    system "#{bin}/cw2mkr", '-h'
  end
end
