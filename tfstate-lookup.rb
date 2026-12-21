class TfstateLookup < Formula
  desc 'Lookup resource attributes in tfstate.'
  version '1.14.0'
  homepage 'https://github.com/fujiwara/tfstate-lookup'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.14.0/tfstate-lookup_1.14.0_darwin_arm64.tar.gz'
      sha256 '8c0350f1ea1cf7ce8ad21ce4d7d9c1f923f1d958c877ccc443b81e9fd273feda'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.14.0/tfstate-lookup_1.14.0_darwin_amd64.tar.gz'
      sha256 '98d73dc63a68b40a01871953f18a4a9fc1313afa7e523333d86e61f5173cc80d'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.14.0/tfstate-lookup_1.14.0_linux_arm64.tar.gz'
      sha256 'd7ad8a56e407f504c751ff57f87e846b76ffd781b2aafbb416e6873c084b7c17'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.14.0/tfstate-lookup_1.14.0_linux_amd64.tar.gz'
      sha256 '3deb0ee575fbdfce7547db7d8cbfc861b9d82e92c8e669c41c44a64674894edd'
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
