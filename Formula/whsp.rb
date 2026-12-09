# The whsp command-line client, and only that: whsp-server isn't packaged. The desktop app, if there is one, is a
# separate cask, whsp-app: a formula and a cask with one name would make `brew install whsp` ambiguous.
class Whsp < Formula
  desc "Command-line client for end-to-end encrypted push notifications"
  homepage "https://whsp.dev/"
  # Stated, not guessed: Homebrew would read the 64 in linux-x64 and linux-arm64 as the version.
  version "1.3.1"
  # Prebuilt Kotlin/Native binaries from whsp's scripts/dist.sh (the macOS one signed and notarised), attached to
  # whsp's GitHub release; its SHA256SUMS has the sha256s to put here.
  # PolyForm Strict 1.0.0 with two additional permissions (whsp's LICENSE): no SPDX identifier covers it.
  license :cannot_represent

  livecheck do
    url :stable
    strategy :github_latest
  end

  # On a Mac, Apple silicon only: there's no Intel build. Linux has x86-64 and arm64.
  on_macos do
    on_arm do
      url "https://github.com/whsp-dev/whsp/releases/download/v1.3.1/whsp-1.3.1-macos-arm64.tar.gz"
      sha256 "de733c63f1591c2534d6f7cd06ceaf3afb4acea460e541939dd772b838d76132"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/whsp-dev/whsp/releases/download/v1.3.1/whsp-1.3.1-linux-x64.tar.gz"
      sha256 "facb1365b9b131a9b5671b560ac49fd72be5dc945a8621d0c4676eb19425b8a0"
    end
    on_arm do
      url "https://github.com/whsp-dev/whsp/releases/download/v1.3.1/whsp-1.3.1-linux-arm64.tar.gz"
      sha256 "a5a64b653dd9650be3ec3828283bde5064149f31ed37af0b713e20abb34e33c7"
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
