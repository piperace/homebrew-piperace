class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.24"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.24/piperace-darwin-arm64"
      sha256 "3fc9cc29297b7be28f1193dbb428f066c2bdd4d4dc294dda1d61da6ffdab683a"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.24/piperace-darwin-amd64"
      sha256 "ffe022c0c021b462cc5c32fd7a9b64d56e8a7465fafb4e0a46ef16f85ca0cb11"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.24/piperace-linux-arm64"
      sha256 "d0ac976551866a8ee6a786ef399be9eab2685d695fce9a4e3fcefa2a2372bc42"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.24/piperace-linux-amd64"
      sha256 "9499e1c3527dfc65bf745dc2b9727ca15b624d744be01816b6a9e98aa958757f"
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
