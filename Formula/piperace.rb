class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.28"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.28/piperace-darwin-arm64"
      sha256 "ff16d0c560cd899b6a3542d47f627f099a26c3f588affa17801ae1d035df6dd0"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.28/piperace-darwin-amd64"
      sha256 "daef28c57f5fe8f87dbf8eed8b3be412c9c08cdb43a65f044716d1af6d30c90b"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.28/piperace-linux-arm64"
      sha256 "0e29d0488017c391f5fa6b493875056d207a8384cfa4461cf1ace0528fde29b0"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.28/piperace-linux-amd64"
      sha256 "ccd248b8ad29d30474fbb32669618e89479e24c20ec5d800e66a0964f25de04e"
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
