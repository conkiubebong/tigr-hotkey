# tigr-hotkey

Global keyboard shortcuts for Tigr: register key combinations system-wide and poll for them in an event loop. Windows x64 only (`RegisterHotKey` from user32).

## Install

```
daomai install tigr-hotkey
```

No release package has been published yet, so this command does not work for now. Until then, clone the repository and pass its path: `daomai run app.tg --path <path-to-tigr-hotkey>`.

## Quick start

```tigr
import hotkey

def main() -> None:
    save = hotkey.HotkeyDef(id="save", key="J", ctrl=True, alt=True, shift=True)
    if not hotkey.hotkey_register([save]):
        print("could not register the hotkey")
        return
    print("press Ctrl+Alt+Shift+J within 10 seconds")
    for _ in range(20):
        if hotkey.hotkey_poll(500).id == "save":
            print("save pressed")
            break
    hotkey.hotkey_unregister_all()

main()
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `hotkey` | `HotkeyDef`, `HotkeyEvent`, `hotkey_register`, `hotkey_unregister`, `hotkey_unregister_all` | [Registering hotkeys](hotkey/docs/registering.md) |
| `hotkey` | `hotkey_poll` | [Receiving events](hotkey/docs/events.md) |

Read the [known limitations](hotkey/docs/troubleshooting.md) before relying on rapid key presses. Full index: [hotkey/docs/README.md](hotkey/docs/README.md). Licence: MIT or Apache-2.0.
