class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.32"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.32/piperace-darwin-arm64"
      sha256 "c7114f0c5554b0bfa24cf86f661759a96a56ddf98f40424308696f9ae8d032db"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.32/piperace-darwin-amd64"
      sha256 "7b00c6af02e81a27d864fe233364d1ac00fb252410c311d4a12156e62c2f4a94"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.32/piperace-linux-arm64"
      sha256 "67b3897944b031700221d5f72faa981fc203b4692223f6ac1bd97a20602f2d66"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.32/piperace-linux-amd64"
      sha256 "058d35166a5c45eb9b84eccf61c4ff111591ef0b41d472fd6cfa9de5bdf0fdf9"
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
