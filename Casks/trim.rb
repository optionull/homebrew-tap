# Written by trim's release workflow from packaging/homebrew/trim.rb in https://github.com/optionull/trim;
# change it there, not here.
cask "trim" do
  version "0.1.1"
  sha256 "17140a78551e4452ac27efbc768d08d044b8c81b57c261056acd38f5c3692c27"

  url "https://github.com/optionull/trim/releases/download/v#{version}/Trim-arm64.zip"
  name "Trim"
  desc "A trimmed IDE around Neovim, and Shim, a lightweight native Neovim for single files"
  homepage "https://trim.optionull.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia
  # Always the latest nvim, from Homebrew. The apps also carry one as a fallback for installs that are not through brew.
  depends_on formula: "neovim"

  app "Trim.app"
  app "Shim.app"
  # The tool agents use to write and check walkthroughs: `trim walk new|check|stamp|open`, `trim skill install`.
  binary "#{appdir}/Trim.app/Contents/Helpers/trim"

  uninstall quit: [
    "io.github.mpdreamz.trim",
    "io.github.mpdreamz.shim",
  ]

  zap trash: [
    "~/Library/Application Support/trim",
    "~/Library/Caches/io.github.mpdreamz.trim",
    "~/Library/Caches/trim",
    "~/Library/Preferences/io.github.mpdreamz.trim.plist",
    "~/Library/Preferences/io.github.mpdreamz.shim.plist",
    "~/.config/trim",
    "~/.local/share/trim",
    "~/.local/state/trim",
  ]
end
