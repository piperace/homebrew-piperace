class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.21"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.21/piperace-darwin-arm64"
      sha256 "941c8f0b91107e7fd1fa31e28d19d22ecd03695dec97521f09c3f1c4f030d646"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.21/piperace-darwin-amd64"
      sha256 "a724d72d178eff1a8cf198f210d6056992b8336d136f633043204c1ed6329206"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.21/piperace-linux-arm64"
      sha256 "c2c8e6dca45ec41cbb37f0d296d043a4430fd686c2aae1dc6e4c6942171491e4"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.21/piperace-linux-amd64"
      sha256 "c9a2c7fa25420283a80856581538a578a5868ca627d2cd929955d64523d9fd61"
    end
  end

  def install
    binary = Dir["piperace-*"].first
    bin.install binary => "piperace"
    chmod 0755, bin/"piperace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/piperace --version")
  end
end
