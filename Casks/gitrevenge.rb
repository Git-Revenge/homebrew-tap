cask "gitrevenge" do
  version "1.4.1"
  sha256 "24edcdb0559ade5914158b5faaf598387cd25a280741b66d10b49d47c65db7c2"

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
