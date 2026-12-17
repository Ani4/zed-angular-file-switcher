# Zed Angular File Switcher

Jump between an Angular component's `.ts`, `.html`, style and `.spec.ts` files (plus NgRx actions/effects/reducer) in [Zed](https://zed.dev) with one keystroke. Inspired by the VS Code extension *Angular File Changer*.

This isn't a Zed store extension: Zed extensions can't add keybindings or editor commands yet. It uses a small shell script, Zed tasks and keybindings instead.

## Install

```sh
git clone https://github.com/Ani4/zed-angular-file-switcher.git
cd zed-angular-file-switcher
./install.sh
```

The installer copies `ng-switch` to `~/.local/bin` and adds the tasks and keybindings to your Zed config:

- If you have no `tasks.json` or `keymap.json` yet, it creates them.
- If they're plain JSON, it merges with `jq` and saves a `.bak` backup first.
- If they contain comments, it leaves them alone and tells you to paste the entries from this repo yourself.

Needs `bash` and the `zed` (or `zeditor`) CLI on your `PATH`. `jq` is needed only to merge into existing configs.

## Keys

| Key | Opens |
|---|---|
| `alt-t` | `.ts` |
| `alt-h` | `.html` |
| `alt-c` | style (`.scss` / `.sass` / `.less` / `.css`, first found) |
| `alt-s` | `.spec.ts` |
| `alt-a` | `*.actions.ts` |
| `alt-e` | `*.effects.ts` |
| `alt-r` | `*.reducer.ts` / `*.reducers.ts` |

They work from any file in the set. You can also run them from the command palette: `task: spawn`, then type `ng:`. To change a key, edit `~/.config/zed/keymap.json`.

If the target file doesn't exist, nothing happens.

## CLI

```sh
ng-switch src/app/foo/foo.component.ts html   # prints the path
ng-switch src/app/foo/foo.component.ts html --open
```

## License

MIT
