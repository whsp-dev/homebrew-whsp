# The whsp command-line client, and only that: whsp-server isn't packaged. The desktop app, if there is one, is a
# separate cask, whsp-app: a formula and a cask with one name would make `brew install whsp` ambiguous.
class Whsp < Formula
  desc "Command-line client for end-to-end encrypted push notifications"
  homepage "https://whsp.dev/"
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
      url "https://github.com/whsp-dev/whsp/releases/download/v1.0.1/whsp-1.0.1-macos-arm64.tar.gz"
      sha256 "92cca6581f8b346f3a62844871c15c6583f9121f2f81cce99b6965f955eb5c39"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/whsp-dev/whsp/releases/download/v1.0.1/whsp-1.0.1-linux-x64.tar.gz"
      sha256 "1ed77ddde44c9b2493339935a213e7a423293da56c5061f7da8072ec99e6bcd4"
    end
    on_arm do
      url "https://github.com/whsp-dev/whsp/releases/download/v1.0.1/whsp-1.0.1-linux-arm64.tar.gz"
      sha256 "dd85cff0287261a8667ccb65e22c5db541dee0b7a1c9a07d8bb524d1ff936a72"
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
