class Atomic < Formula
  desc "Local-first search, links, and MCP server for Markdown notes"
  homepage "https://atomic.wiki"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/swilleylabs/atomic-wiki/releases/download/v#{version}/atomic-osx-arm64.tar.gz"
      sha256 "d52bbb817a4c1f5a30bf79b6906e3a368b3fd4fe553c66a57eb1afeaef3d8682"
    end
    on_intel do
      url "https://github.com/swilleylabs/atomic-wiki/releases/download/v#{version}/atomic-osx-x64.tar.gz"
      sha256 "e666085470da448a0c72e7b97d07b10c9d6a648dfa415fe8ef36e14cb72a3b0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/swilleylabs/atomic-wiki/releases/download/v#{version}/atomic-linux-arm64.tar.gz"
      sha256 "8b0cead56efcaae2074768446b39c82397f25e4d1028050e5d60662dbf98286e"
    end
    on_intel do
      url "https://github.com/swilleylabs/atomic-wiki/releases/download/v#{version}/atomic-linux-x64.tar.gz"
      sha256 "1eb3d8226ac0bd54b5e75991b79854a9b36c2084c790952f1573c875eaa6d095"
    end
  end

  def install
    bin.install "atomic"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atomic --version")
    system bin/"atomic", "init"
    assert_path_exists testpath/".atomic/config.toml"
  end
end
