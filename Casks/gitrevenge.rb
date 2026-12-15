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

  depends_on macos: :ventura

  app "Git Revenge.app"
  # The `gitrevenge` command for a terminal, as the app's own "Install the gitrevenge command"
  # writes it. It returns at once. `open -a` hands a running app no arguments, so -n starts
  # another, which passes them to the one running and exits; and `open` starts the app in /,
  # so the app is told the folder the command was run in, for `gitrevenge .`. --version and
  # --help run the app's binary itself, which prints them and exits: `open` would lose them.
  command_wrapper "gitrevenge",
                  content: <<~SH
                    #!/bin/sh
                    case "$1" in --version|-v|--help|-h) exec "#{appdir}/Git Revenge.app/Contents/MacOS/gitrevenge" "$@" ;; esac
                    exec /usr/bin/open -n -a "#{appdir}/Git Revenge.app" --env GITREVENGE_CWD="$PWD" --args "$@"
                  SH
  # `git revenge`: git runs git-revenge from the PATH.
  command_wrapper "git-revenge",
                  content: <<~SH
                    #!/bin/sh
                    exec "#{HOMEBREW_PREFIX}/bin/gitrevenge" "$@"
                  SH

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
