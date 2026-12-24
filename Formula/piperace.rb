class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.31"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.31/piperace-darwin-arm64"
      sha256 "0f6476b580f808d2c6b7f8eb751f1670a33c5fbe02286b7add3d6db5d0fc3f6c"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.31/piperace-darwin-amd64"
      sha256 "64dd566aaca32e172e5679af005dcf9a3936e86dee3740616487a89b64dcd572"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.31/piperace-linux-arm64"
      sha256 "2cdca6856715faf0010e8d725bdde032e1b9319550cc5daaf96dd5586390c238"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.31/piperace-linux-amd64"
      sha256 "0b3f6d00264236fdc366e8029a7e4652af925f17270fd3b6288f7f8e3ee70cdd"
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
