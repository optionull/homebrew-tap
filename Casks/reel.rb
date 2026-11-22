# Written by reel's release workflow from packaging/homebrew/reel.rb in https://github.com/optionull/reel;
# change it there, not here.
cask "reel" do
  version "0.7.0"
  sha256 "09382fefc02c583ff895a09346692422c59ace3e06230e90fc3ccb6bd6924918"

  url "https://github.com/optionull/reel/releases/download/v#{version}/reel-arm64.zip"
  name "reel"
  desc "Record app and web page demos from a script, with sound"
  homepage "https://reel.optionull.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "reel"
  app "Reel Companion.app"

  caveats <<~EOS
    reel records with Screen Recording and drives apps with Accessibility, both granted to the terminal it runs in:
    `reel doctor` says what is missing. Web pages need nothing more; WebKit is built in.
    Reel Companion, in the menu bar, shows what a run is doing; reel opens it when it records (REEL_COMPANION=0 not).
  EOS
end
