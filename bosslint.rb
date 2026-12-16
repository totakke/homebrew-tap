class Bosslint < Formula
  desc "Run all your linters on Git-changed files with one command"
  homepage "https://github.com/totakke/bosslint"
  version "0.11.192"

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/totakke/bosslint/releases/download/v#{version}/bosslint_linux_aarch64"
      sha256 "41c9edce6d2f6739ca1748afb086d7be5fbce0e6f01f967783de3b801b87ccfc"
    else
      url "https://github.com/totakke/bosslint/releases/download/v#{version}/bosslint_linux_amd64"
      sha256 "93c88ff269ca33257bd561a4a11c780cfaef880e9ba8aa63037e7635f00e362a"
    end
  else
    depends_on arch: :arm64

    url "https://github.com/totakke/bosslint/releases/download/v#{version}/bosslint_macos_aarch64"
    sha256 "d66eace55762b93effbbba8d90c775a2778acd7c8521d5136ff149c29668c6a4"
  end

  def install
    bin.install Dir["bosslint_*"].first => "bosslint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bosslint --version")
  end
end
