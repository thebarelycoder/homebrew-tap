# The Barely Coder's Homebrew Tap

## Gung

A desktop blob that dances to whatever is playing. Apple silicon, macOS 14.2 or later.

```sh
brew install --cask thebarelycoder/tap/gung
```

## Nub

A dot on the edge of the screen that grows into a panel when you hover it. The panel controls Spotify, answers Claude Code's permission prompts, switches between AWS accounts, and shows how much is left of your Claude and Codex plans. Apple silicon, macOS 14 or later.

```sh
brew install --cask thebarelycoder/tap/nub
```

Use the full name. `brew install nub` is another program.

### What Nub does on your Mac

The source is not public yet, so here is what it reads, changes, keeps and sends. Turn a control off in the settings, and Nub stops doing its part of this. Only the hook in Claude Code's settings stays until you click Disconnect.

- **Network**: Nub fetches one thing itself, the cover of the track that is playing, from the address Spotify gives it. Covers stay for a while in Nub's cache on your Mac, `~/Library/Caches/com.barelycoder.nub`, with their address and when they were fetched. There are no analytics. The programs it starts (`awsesh`, `claude` and `codex`) use the network as they always do.
- **Claude Code**: nothing is changed until you click Connect. Nub does read `~/.claude/settings.json` before that too, about twice a minute, to see whether its hook is there. Connect adds a `PermissionRequest` hook to that file and keeps your other settings. Claude Code's permission prompts then also go to Nub, over a socket on your Mac that only your own user can open. The normal prompt stays up, and Nub only answers when you click Deny or Allow once. To see whether a prompt is still waiting, it reads the files in `~/.claude/sessions` and the end of that session's log, which holds the conversation. It only looks there for the request and its result, and keeps and sends none of it.
- **Spotify**: Nub asks what is playing, and sends play, pause, next and previous. macOS asks for your permission first. If Spotify is not running, a click starts it.
- **AWS accounts**: Nub reads the files that `awsesh` and sesh-bar keep. Some of them also hold sign-in tokens and keys, which Nub skips. When you click an account or a session, `awsesh` does the switch or the sign-in. The arrow opens the AWS console in your browser, through your sign-in page, with the account's ID and the role in the address.
- **AI usage**: Nub starts `claude` and `codex` and asks them for your limits, when it starts and when you open the panel. While the panel stays open, as with a pinned card, it asks again every few minutes, or every minute if it got no answer. They use their own sign-in, which Nub never sees.
- **Mouse**: Nub follows where the pointer is, to know when you hover the dot. It does not read what you type in other apps or what is on your screen.

Before you uninstall, click Disconnect in Nub's settings to take the hook out of `~/.claude/settings.json`. The button is under Claude Code approvals, and only there while that control is on. If you forget, the hook stays there but does nothing.

## Moved

These have moved to the [elva-labs tap](https://github.com/elva-labs/homebrew-elva):

- [all-the-ports](https://github.com/elva-labs/all-the-ports)
- [authreach](https://github.com/elva-labs/authreach)
- [sesh-bar](https://github.com/elva-labs/sesh-bar)

```sh
brew install --cask elva-labs/elva/all-the-ports
brew install --cask elva-labs/elva/authreach
brew install --cask elva-labs/elva/sesh-bar
```
