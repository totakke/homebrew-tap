class Bosslint < Formula
  desc "One command to run multiple linters under Git version control"
  homepage "https://github.com/totakke/bosslint"
  version "0.10.159"

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/totakke/bosslint/releases/download/v#{version}/bosslint_linux_aarch64"
      sha256 "67a4d697b61692fb319222f544549a61d35cc61e8fd5ebd9119433906a8ebe5e"
    else
      url "https://github.com/totakke/bosslint/releases/download/v#{version}/bosslint_linux_amd64"
      sha256 "7e523a9ea86ef9e43c0cafe52826ac264548629233efa4d372b10f67a056f433"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/totakke/bosslint/releases/download/v#{version}/bosslint_macos_aarch64"
      sha256 "3488122810a3a822a440e4fd229c23c277fd7caf7bedbaeaa991c653c179babd"
    end
  end

  def install
    bin.install Dir["bosslint_*"].first => "bosslint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bosslint --version")
  end
end
