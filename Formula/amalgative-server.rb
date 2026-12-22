class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.14"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.14/amalgative-server-0.2.14-macos-arm64.zip"
      sha256 "971136fce82da2d347fcdc6ca10f85798b53c85a808c1fe8d179381ab0d1714a"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.14/amalgative-server-0.2.14-macos-x64.zip"
      sha256 "647a4c4e57951bcbc983afd3769812f0eb55190bc2a7f2696ec55f2da048d1ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.14/amalgative-server-0.2.14-linux-arm64.zip"
      sha256 "f5bdd4bc191fa3f4271b86dae222287c60a5c2a25232aebc431d1d0d5b9677e1"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.14/amalgative-server-0.2.14-linux-x64.zip"
      sha256 "107ff9aa683f6ea0da21ae22a9a7ab284a4063580de3327c71e6c8bef37ae0f1"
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