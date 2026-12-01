# macOS Copy Path — Finder Quick Actions

Two tiny Finder Quick Actions that copy the full path of any file or folder — right from the right-click menu.

| Action | What goes to the clipboard | Example |
|---|---|---|
| **Copy Path** | Plain absolute path(s), one per line | `/Users/me/My Docs/report final.pdf` |
| **Copy Path for Terminal** | Shell-escaped path(s), space-separated, ready to paste after a command | `/Users/me/My\ Docs/report\ final.pdf` |

Works with multiple selected items, on the Desktop and in any Finder window. A notification confirms the copy.

## Install

```bash
git clone https://github.com/LevKorm/macos-copy-path.git
cd macos-copy-path && ./install.sh
```

Or just double-click each `.workflow` in `workflows/` and press **Install**.

## Use

Right-click a file or folder → **Quick Actions** (or **Services**) → **Copy Path** / **Copy Path for Terminal**.

Tip: assign a keyboard shortcut in **System Settings → Keyboard → Keyboard Shortcuts → Services → Files and Folders**.

## How it works

Each action is an Automator *Run Shell Script* step (zsh) that receives the selected files as arguments:

```zsh
# Copy Path
printf "%s" "${(F)@}" | pbcopy

# Copy Path for Terminal
out=(); for f in "$@"; do out+=("${(q-)f}"); done
printf "%s" "${out[*]}" | pbcopy
```

## Uninstall

```bash
rm -rf ~/Library/Services/"Copy Path.workflow" ~/Library/Services/"Copy Path for Terminal.workflow"
```

---

### 🇺🇦 Коротко

Два Quick Action для Finder: правою кнопкою по файлу чи папці → **Copy Path** (звичайний шлях) або **Copy Path for Terminal** (шлях з екрануванням пробілів, щоб одразу вставити в термінал). Встановлення — `./install.sh`.

## License

MIT
