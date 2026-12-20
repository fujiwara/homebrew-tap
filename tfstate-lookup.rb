class TfstateLookup < Formula
  desc 'Lookup resource attributes in tfstate.'
  version '1.13.0'
  homepage 'https://github.com/fujiwara/tfstate-lookup'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.13.0/tfstate-lookup_1.13.0_darwin_arm64.tar.gz'
      sha256 'dacbc6543bed0e1ef047b19f5889feae449792258fdf4eabc48516c60e08eb5e'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.13.0/tfstate-lookup_1.13.0_darwin_amd64.tar.gz'
      sha256 'd9ce44bcc762a90ea79c9a395fdb5f9acf24a8e4491ab0b7c27b9e39ca8f5206'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.13.0/tfstate-lookup_1.13.0_linux_arm64.tar.gz'
      sha256 '242ef61519e3ddea3e718ad5381c05af5c58567cf1a0e8c773ba5022d72593a0'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.13.0/tfstate-lookup_1.13.0_linux_amd64.tar.gz'
      sha256 'ee71ee627e75a7d66a43d01c5fbaf0cbc3831f74dca284bcd0a2aef530fcfa42'
    end
  end

  head do
    url 'https://github.com/fujiwara/tfstate-lookup.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'tfstate-lookup'
  end
end
