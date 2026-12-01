class Mqsubscriber < Formula
  desc 'A subscriber for Sakura SimpleMQ and RabbitMQ.'
  version '0.8.0'
  homepage 'https://github.com/fujiwara/mqsubscriber'
  license 'MIT'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/mqsubscriber/releases/download/v0.8.0/mqsubscriber_v0.8.0_darwin_arm64.tar.gz'
      sha256 '2b0de6fada079924d42a5c7b5df76c9f73e596eb927bc09ac8995728d4aacc76'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/mqsubscriber/releases/download/v0.8.0/mqsubscriber_v0.8.0_darwin_amd64.tar.gz'
      sha256 '76689cd454666797815d98674dabaefafcde51551fcbc66290f36a8da690adf9'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/mqsubscriber/releases/download/v0.8.0/mqsubscriber_v0.8.0_linux_arm64.tar.gz'
      sha256 '9de6fd880d93ce9c155d7ce590be8fa3b291282cfd83d214c221bcd1362b9532'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/mqsubscriber/releases/download/v0.8.0/mqsubscriber_v0.8.0_linux_amd64.tar.gz'
      sha256 '4abccead203618cf15c22720c37a1ba985342e3adfb556cc5aa2609eb16ba72a'
    end
  end

  head do
    url 'https://github.com/fujiwara/mqsubscriber.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'mqsubscriber'
  end

  test do
    system "#{bin}/mqsubscriber", '-h'
  end
end
