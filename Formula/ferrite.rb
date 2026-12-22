class Ferrite < Formula
  desc "Use NTFS volumes read-write on macOS without a kernel extension"
  homepage "https://github.com/lightcode4/ferrite"
  url "https://github.com/lightcode4/ferrite/releases/download/v#{version}/Ferrite-#{version}-macos-arm64.zip"
  sha256 "9f90662f968269de8b51b7dc01124d165af9da755da0fe280925597b6676ad2c"
  version "0.1.2"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    inner = "Ferrite-#{version}-macos-arm64"
    bin.install "#{inner}/ferrite"
    prefix.install "#{inner}/Ferrite.app"
    prefix.install "#{inner}/README.txt" if File.exist?("#{inner}/README.txt")
    prefix.install "#{inner}/RELEASE.md" if File.exist?("#{inner}/RELEASE.md")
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
