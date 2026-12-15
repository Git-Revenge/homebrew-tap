cask "gitrevenge" do
  version "1.3.0"
  sha256 "b16e27b5e4d0a9efacb6d959778c2e8f3afd89c4d7db1ac5e254a1499e6c0d1d"

  url "https://github.com/Git-Revenge/GitRevenge/releases/download/v#{version}/GitRevenge-#{version}-macos-universal.dmg"
  name "Git Revenge"
  desc "Fast, local-only desktop git client for very large repositories"
  homepage "https://gitrevenge.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Git Revenge.app"
  # The `gitrevenge` command for a terminal. It opens the app the way Finder does, so it
  # returns at once and brings a running Git Revenge forward instead of starting another.
  command_wrapper "gitrevenge",
                  executable: "/usr/bin/open",
                  args:       ["-a", "#{appdir}/Git Revenge.app", "--args"]

  zap trash: [
    "~/Library/Application Support/GitRevenge",
    "~/Library/Caches/com.gitrevenge.gitrevenge",
    "~/Library/Caches/com.risadams.gitrevenge",
    "~/Library/HTTPStorages/com.gitrevenge.gitrevenge",
    "~/Library/HTTPStorages/com.risadams.gitrevenge",
    "~/Library/Preferences/com.gitrevenge.gitrevenge.plist",
    "~/Library/Preferences/com.risadams.gitrevenge.plist",
    "~/Library/Saved Application State/com.gitrevenge.gitrevenge.savedState",
    "~/Library/Saved Application State/com.risadams.gitrevenge.savedState",
    "~/Library/WebKit/com.gitrevenge.gitrevenge",
    "~/Library/WebKit/com.risadams.gitrevenge",
  ]
end
