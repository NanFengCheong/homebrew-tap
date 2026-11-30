class FanMenu < Formula
  desc "Native macOS menu bar fan controller for Apple Silicon"
  homepage "https://github.com/NanFengCheong/mac-fan-menu"
  url "https://github.com/NanFengCheong/mac-fan-menu/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "8ae2f889d813a7d453d668943edc2d5be14db990a708b6404a39939f15c334c5"
  license "MIT"
  version "0.1.3"

  depends_on macos: :sonoma

  def install
    system "./build.sh"
    libexec.install "build/FanMenu.app"
  end

  def caveats
    <<~EOS
      Launch it with:
        open #{opt_libexec}/FanMenu.app

      Fan writes need the root-owned setuid helper (one-time):
        sudo install -m 4555 -o root -o wheel \\
          #{opt_libexec}/FanMenu.app/Contents/Helpers/fanmenu-helper \\
          /usr/local/bin/fanmenu-helper

      Without it the app still reads temperatures but will not drive the fans.
      Quit Macs Fan Control or other fan tools first; their privileged
      helpers win writes and this app will warn you about the conflict.
    EOS
  end

  test do
    app = libexec/"FanMenu.app/Contents/MacOS/FanMenu"
    helper = libexec/"FanMenu.app/Contents/Helpers/fanmenu-helper"
    assert_path_exists app
    assert_path_exists helper
    assert_predicate app, :executable?
    assert_predicate helper, :executable?
  end
end
