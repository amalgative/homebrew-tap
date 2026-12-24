class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.18"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.18/amalgative-server-0.2.18-macos-arm64.zip"
      sha256 "b087f9e6070fc4d2fefcf130e7e9d68734006e8118cfb2ab96e6661ffc8c1bae"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.18/amalgative-server-0.2.18-macos-x64.zip"
      sha256 "ac9d88616936f536ba7f68cedddd236be97d2b9e33caabb65db085cd8c600c7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.18/amalgative-server-0.2.18-linux-arm64.zip"
      sha256 "bb50989e5619d4c7a99c4b0b62f3f3feb3142d791562bcc577a70412deae08e1"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.18/amalgative-server-0.2.18-linux-x64.zip"
      sha256 "9277a375b178e49ea9de8865a6d6a1b48e414ac1517537a105b09a18f2116145"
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