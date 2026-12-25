cask "pastegate" do
  version "0.1.0"
  sha256 "6b46a09af8b836fe37ed347ae1d5a68c049fd7327ec6e950db954c956615b79c"

  url "https://github.com/GeiserX/PasteGate/releases/download/v#{version}/PasteGate-#{version}-macos.zip"
  name "PasteGate"
  desc "Puts a separate rule on each direction of Universal Clipboard"
  homepage "https://github.com/GeiserX/PasteGate"

  depends_on macos: :ventura

  app "PasteGate.app"
  binary "#{appdir}/PasteGate.app/Contents/MacOS/pastegate"

  # A normal quit gives macOS its own clipboard settings back.
  uninstall quit: "io.github.geiserx.pastegate"

  zap trash: "~/Library/Application Support/PasteGate"
end
