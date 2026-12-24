class AmalgativeServer < Formula
  desc "Apache-2.0 self-hosted collaboration server for Amalgative Redline, Draft, and Sequence"
  homepage "https://amalgative.com/software/server/"
  version "0.2.16"
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.16/amalgative-server-0.2.16-macos-arm64.zip"
      sha256 "f815ea260c683eb92be124d6f9ba934cacebabe878bed501a7e780c4ddd0daed"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.16/amalgative-server-0.2.16-macos-x64.zip"
      sha256 "5ad44fe38e87d8f186ff0e8d61bfe420769d000b2ddda30eb5e0344a2cfea6e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/amalgative/Server/releases/download/v0.2.16/amalgative-server-0.2.16-linux-arm64.zip"
      sha256 "311731400f6b3597faca052e0aafab9d43f2726e4c6b820729cad2cf5ac5a7e8"
    end
    on_intel do
      url "https://github.com/amalgative/Server/releases/download/v0.2.16/amalgative-server-0.2.16-linux-x64.zip"
      sha256 "fa1eb9eb250db59f8de7f99f2aa45ba18c01e7b37fbca067883089cf2d343521"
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