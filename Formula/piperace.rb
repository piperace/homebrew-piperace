class Piperace < Formula
  desc "Expose local ports through a Piperace tunnel"
  homepage "https://piperace.com"
  version "1.7.29"

  on_macos do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.29/piperace-darwin-arm64"
      sha256 "b34aa0a3a8223dd301b1670ffa0a7e263bc9fa61c020e7795a85acfbd415c8c2"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.29/piperace-darwin-amd64"
      sha256 "a64b1607c8a65f4bb07d7b4cc68bc4e1b4f33fc19cb5f2911d0ff193f2885643"
    end
  end

  on_linux do
    on_arm do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.29/piperace-linux-arm64"
      sha256 "9e240cfa4e51b5902bc5f74d49da8add9ee05fc990c0d54772034c18342a4ace"
    end
    on_intel do
      url "https://piperace-downloads.s3.us-east-1.amazonaws.com/1.7.29/piperace-linux-amd64"
      sha256 "f0e1b07ef44084c085974504fd5b712b812e1bb5cb6218e3a597c6f378013801"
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
