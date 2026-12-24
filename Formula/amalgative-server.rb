class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.17"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.17/amalgative-server-0.2.17-macos-arm64.zip"
      sha256 "6ff510825becfac5d65202cbe4b321cc5bc1d0e1421615ef6d6f8aabf9e670ee"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.17/amalgative-server-0.2.17-macos-x64.zip"
      sha256 "173e296f42bd891f7bd705251f7f02faf4f855a5563ac34dc38cec8fe2024e50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.17/amalgative-server-0.2.17-linux-arm64.zip"
      sha256 "900d438438d9ff58a698549a89ff93c5694599fa7a99338da60ded9b2fbfd6f4"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.17/amalgative-server-0.2.17-linux-x64.zip"
      sha256 "ee6c161fcc805423d742d2fc17edd106789df9e8021761197cb6b819b68923fe"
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