class Ferrite < Formula
  desc "Use NTFS volumes read-write on macOS without a kernel extension"
  homepage "https://github.com/lightcode4/ferrite"
  version "0.1.3"
  url "https://github.com/lightcode4/ferrite/releases/download/v#{version}/Ferrite-#{version}-macos-arm64.zip"
  sha256 "a6309a565dfbf502cbd129df6b6868ee62c5ad23ade8c49b8325ef16a314648c"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The archive has one top-level folder, which Homebrew may or may not strip while unpacking.
    root = Pathname(Dir["*/ferrite", "ferrite"].first).dirname
    bin.install root/"ferrite"
    prefix.install root/"Ferrite.app"
    prefix.install root/"README.txt" if (root/"README.txt").exist?
    prefix.install root/"RELEASE.md" if (root/"RELEASE.md").exist?
  end

  def caveats
    <<~EOS
      The app is ad-hoc signed, so it stays in the Cellar instead of /Applications:

        open #{opt_prefix}/Ferrite.app

      Mounting a volume needs no privilege; mounting a raw Windows disk asks macOS for
      authorization of that one device, in a system dialog. There is no kernel extension,
      no privileged daemon and no sudo anywhere in the path.

      The FSKit extension in the archive is inert: macOS will not load an ad-hoc bundle.
      Mounting goes through a loopback NFS server instead (see RELEASE.md).
    EOS
  end

  test do
    system bin/"ferrite", "image", "create", "t.img", "--size", "33554432", "--label", "HOMEBREW"
    assert_match "HOMEBREW", shell_output("#{bin}/ferrite info t.img")
  end
end
