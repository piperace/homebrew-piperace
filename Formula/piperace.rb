class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.25"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.25/piperace-darwin-arm64"
      sha256 "a54b7e7c6de95cadab9c943a22dcf64886f3e8440802d0a1215d8802682db408"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.25/piperace-darwin-amd64"
      sha256 "b5942bb4b5d0bb6d8f75df6cd0a64d2995aac4b61f708562e013552d3865e71c"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.25/piperace-linux-arm64"
      sha256 "fc5048533acc5f014393b22cc249633d7f6dbf5ee9bfe33b744522ba63b339a0"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.25/piperace-linux-amd64"
      sha256 "9869adabd32b39a4db7cad66145bc1e2b081f02c091ac41b48793abee3994b28"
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
