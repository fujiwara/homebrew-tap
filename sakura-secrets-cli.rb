class SakuraSecretsCli < Formula
  version '0.4.0'
  homepage 'https://github.com/fujiwara/sakura-secrets-cli'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/sakura-secrets-cli/releases/download/v0.4.0/sakura-secrets-cli_v0.4.0_darwin_arm64.tar.gz'
      sha256 '8e6aa0ea64675ed212028d793a7191f73cad76c276e34bfa2a8075dd7cbfe3c3'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/sakura-secrets-cli/releases/download/v0.4.0/sakura-secrets-cli_v0.4.0_darwin_amd64.tar.gz'
      sha256 'a893f741ca072b5032fd15bd6e1956aa9903763f5549e12c6e82a5a3f45be2dd'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/sakura-secrets-cli/releases/download/v0.4.0/sakura-secrets-cli_v0.4.0_linux_arm64.tar.gz'
      sha256 '72d6ab8363083704e7fa1a0d9dc2c94eb499efbabc85073111d0441e8a335908'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/sakura-secrets-cli/releases/download/v0.4.0/sakura-secrets-cli_v0.4.0_linux_amd64.tar.gz'
      sha256 'cb0f31ad929875bed7d823926695fffaa02041b4e3ca64e9f145ec1ed5ad5ef7'
    end
  end

  head do
    url 'https://github.com/fujiwara/sakura-secrets-cli.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'sakura-secrets-cli'
  end
end
