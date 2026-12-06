# The whsp command-line client, and only that: whsp-server isn't packaged. The desktop app, if there is one, is a
# separate cask, whsp-app: a formula and a cask with one name would make `brew install whsp` ambiguous.
class Whsp < Formula
  desc "Command-line client for end-to-end encrypted push notifications"
  homepage "https://whsp.dev/"
  # Prebuilt Kotlin/Native binaries from whsp's scripts/dist.sh, released at github.com/whsp-dev/whsp-releases (the
  # source stays private); each release's SHA256SUMS has the sha256s to put here.
  # PolyForm Strict 1.0.0 with two additional permissions (whsp's LICENSE): no SPDX identifier covers it.
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  # On a Mac, Apple silicon only: there's no Intel build. Linux has x86-64 and arm64.
  on_macos do
    on_arm do
      url "https://github.com/whsp-dev/whsp-releases/releases/download/v1.0.1/whsp-1.0.1-macos-arm64.tar.gz"
      sha256 "c652fb4d2a807caede995b7797db9c1d4961ef4e6efebd70eb999249dbafc2de"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/whsp-dev/whsp-releases/releases/download/v1.0.1/whsp-1.0.1-linux-x64.tar.gz"
      sha256 "05ed6efccd8c450eae3641f8a10e922f56b3a5e137557eb16ba5e469e517d781"
    end
    on_arm do
      url "https://github.com/whsp-dev/whsp-releases/releases/download/v1.0.1/whsp-1.0.1-linux-arm64.tar.gz"
      sha256 "b470c44c38537f50a669893a4a95a7c21381b50dff98421b16e929d6a425a8b2"
    end
    depends_on "zlib"
  end

  def install
    bin.install "bin/whsp"
    # whsp's licence and those of the libraries the binary includes, which the archive carries beside bin/.
    doc.install "LICENSE", "THIRD-PARTY-LICENCES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whsp --version")
    assert_match "end-to-end encrypted push notifications", shell_output("#{bin}/whsp --help")
    # Not signed in: whoami says so and exits 1, without touching the network.
    ENV["XDG_CONFIG_HOME"] = testpath
    assert_match "not signed in", shell_output("#{bin}/whsp whoami 2>&1", 1)
  end
end
