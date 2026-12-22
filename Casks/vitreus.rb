cask "vitreus" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "dc9ae90bc2aed2f62a82fd9289d09fb9ba82727c9eebae8f89e0014c3648b7de",
         intel: "e84afae202f53453349223964153b87a636207216d732bd25957098a8abcc652"

  url "https://github.com/Nominy/vitreus/releases/download/v#{version}/vitreus-macos-#{arch}.tar.gz"
  name "Vitreus"
  desc "Fast, no-nonsense photo viewer"
  homepage "https://nominy.github.io/vitreus"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Vitreus.app"
  binary "#{appdir}/Vitreus.app/Contents/MacOS/vitreus"

  # Ad-hoc signed, not notarized: drop the download quarantine so it opens.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Vitreus.app"]
  end

  zap trash: "~/Library/Application Support/Vitreus"
end
