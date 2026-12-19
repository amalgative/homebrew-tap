class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.12"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.12/amalgative-server-0.2.12-macos-arm64.zip"
      sha256 "c55d713b28d8558717501d26914eb3e55a6446667f83401fb970b44518d1ef5b"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.12/amalgative-server-0.2.12-macos-x64.zip"
      sha256 "05ae71316214caf44cb3bfe11f2e08664164fa5371a4f09fcf545b205277752f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.12/amalgative-server-0.2.12-linux-arm64.zip"
      sha256 "04922f534b3bcdecc64873710b84138974b47a3b8a901a49fffc4b5b11a1bc3e"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.12/amalgative-server-0.2.12-linux-x64.zip"
      sha256 "1f0d52cf53444d35c17ffa4f27b85a6e72ec9205de4b4bdab97747a2a5856795"
    end
  end
  def install
    libexec.install Dir["*"]
    (bin/"amalgative-server").write <<~EOS
      #!/bin/sh
      case "${1:-start}" in
        doctor) shift; exec "#{libexec}/doctor.sh" "$@" ;;
        start) shift; exec "#{libexec}/start.sh" "$@" ;;
        *) exec "#{libexec}/start.sh" "$@" ;;
      esac
    EOS
    chmod 0755, bin/"amalgative-server"
  end
  test do
    assert_match "Node", shell_output("#{bin}/amalgative-server doctor check || true")
  end
end