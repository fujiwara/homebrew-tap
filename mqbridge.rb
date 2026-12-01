class Mqbridge < Formula
  desc 'mqbridge is a replicator between RabbitMQ and Sakura SimpleMQ'
  version '0.5.1'
  homepage 'https://github.com/fujiwara/mqbridge'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/mqbridge/releases/download/v0.5.1/mqbridge_v0.5.1_darwin_arm64.tar.gz'
      sha256 '61717962c9efeb392e2b21e617c51f27288bb66e1450968821e8db4f2769d8f3'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/mqbridge/releases/download/v0.5.1/mqbridge_v0.5.1_darwin_amd64.tar.gz'
      sha256 'b758e2ad9c48f2ed86d69ca2b83a0c20236a2481c7d139a2afdcbc4a5a0a18c0'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/mqbridge/releases/download/v0.5.1/mqbridge_v0.5.1_linux_arm64.tar.gz'
      sha256 '43054e811f9e96d0ee966b170db25fd733812fa44c036f608a9527de517c3437'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/mqbridge/releases/download/v0.5.1/mqbridge_v0.5.1_linux_amd64.tar.gz'
      sha256 '67360b8add5746941fc9036344b4e7da592753cfe4d571ea59b22479f94204f5'
    end
  end

  head do
    url 'https://github.com/fujiwara/mqbridge.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'mqbridge'
  end
end
