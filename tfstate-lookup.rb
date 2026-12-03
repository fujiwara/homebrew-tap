class TfstateLookup < Formula
  desc 'Lookup resource attributes in tfstate.'
  version '1.12.3'
  homepage 'https://github.com/fujiwara/tfstate-lookup'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.12.3/tfstate-lookup_1.12.3_darwin_arm64.tar.gz'
      sha256 '36cf67dddf688559c0deb67b4a34b21b7959763fa84a8f1de4c990e96d3553ea'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.12.3/tfstate-lookup_1.12.3_darwin_amd64.tar.gz'
      sha256 'afbd58d9a7d49fe2a8a53a5413f4827988a89831ce4b4370228d1a679dd0818f'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.12.3/tfstate-lookup_1.12.3_linux_arm64.tar.gz'
      sha256 '3eb5074918c4a6d6701be3e74af9d2a93d763bde6cbef7f2f6fa7fd655986efd'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/tfstate-lookup/releases/download/v1.12.3/tfstate-lookup_1.12.3_linux_amd64.tar.gz'
      sha256 '9c0098ad109f2b65ad96fdc2f5483aa589cf6cfe6c070d7c212209f2389fbe25'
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
