# tigr-hotkey

Global hotkey registration and event polling for Tigr programs.

Register one or more key combinations system-wide. The OS delivers `WM_HOTKEY`
messages to the calling thread; `hotkey_poll` retrieves them and returns a
`HotkeyEvent` with the matching id.

Verified on Windows x64 (user32.dll `RegisterHotKey`).
Linux requires libX11; see `hotkey/_linux.tg` for a starting stub.

## Install

```sh
daomai install tigr-hotkey
```

## Import

```python
import hotkey
```

## Example

```python
import hotkey

defs = [
    hotkey.HotkeyDef(id="save", key="S", ctrl=True),
    hotkey.HotkeyDef(id="quit", key="Q", ctrl=True, shift=True),
]
if hotkey.hotkey_register(defs):
    while True:
        ev = hotkey.hotkey_poll(500)
        if ev.id == "save":
            print("save")
        if ev.id == "quit":
            break
hotkey.hotkey_unregister_all()
```

## API

```python
class HotkeyDef:
    id:    str           # your label for this hotkey
    key:   str           # see key names below
    ctrl:  bool = False
    alt:   bool = False
    shift: bool = False
    win:   bool = False  # Windows key

class HotkeyEvent:
    id: str              # matches HotkeyDef.id, or "" on timeout

def hotkey_register(hotkeys: list[HotkeyDef]) -> bool
def hotkey_unregister(id: str)
def hotkey_unregister_all()
def hotkey_poll(timeout_ms: int) -> HotkeyEvent
```

### Key names

Single letters `A`–`Z` (case-insensitive), digits `0`–`9`, `F1`–`F12`,
`Space`, `Enter`, `Tab`, `BackSpace`, `Delete`, `Escape`,
`Left`, `Right`, `Up`, `Down`, `Home`, `End`, `PageUp`, `PageDown`, `Insert`.

## Origin

Ported from the Windows user32 `RegisterHotKey` / `UnregisterHotKey` API.
Equivalent to the [`global-hotkey`](https://github.com/tauri-apps/global-hotkey)
Rust crate (MIT/Apache-2.0) for the Windows backend.
