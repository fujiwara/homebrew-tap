class Awslim < Formula
  desc 'A simplified alternative to the AWS CLI for limited use cases.'
  version '0.9.2'
  homepage 'https://github.com/fujiwara/awslim'

  on_macos do
    if Hardware::CPU.arm?
      url 'https://github.com/fujiwara/awslim/releases/download/v0.9.2/awslim_0.9.2_darwin_arm64.tar.gz'
      sha256 '35f652e5812e83b23fca02db80588e455b790104c2c4888170d7a2b9952a2c58'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/awslim/releases/download/v0.9.2/awslim_0.9.2_darwin_amd64.tar.gz'
      sha256 '588ae7dda197e32f19dd756b45b4834f049963d5583b9d73d78f63af946b338e'
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url 'https://github.com/fujiwara/awslim/releases/download/v0.9.2/awslim_0.9.2_linux_arm64.tar.gz'
      sha256 '93fa58002fba2e1124b80a76b03389b1396bfb75f478823296364babca0a65e5'
    end
    if Hardware::CPU.intel?
      url 'https://github.com/fujiwara/awslim/releases/download/v0.9.2/awslim_0.9.2_linux_amd64.tar.gz'
      sha256 'fbdfab454ba73a23ad816649d50e0015479b813132221f6362312c77d61aea5a'
    end
  end

  head do
    url 'https://github.com/fujiwara/awslim.git'
    depends_on 'go' => :build
  end

  def install
    if build.head?
      system 'make', 'build'
    end
    bin.install 'awslim'
  end
end
