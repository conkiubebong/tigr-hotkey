# tigr-hotkey

Register system-wide global keyboard shortcuts in Tigr and receive them in an event loop. Windows uses RegisterHotKey; Linux requires libX11.

## Install

```
daomai install tigr-hotkey
```

## Quick start

```tigr
import hotkey

defs: list[hotkey.HotkeyDef] = [
    hotkey.HotkeyDef(id="save",  key="S", ctrl=True),
    hotkey.HotkeyDef(id="quit",  key="Q", ctrl=True, shift=True),
]

if hotkey.hotkey_register(defs):
    running: bool = True
    while running:
        ev: hotkey.HotkeyEvent = hotkey.hotkey_poll(500)
        if ev.id == "save":
            print("save triggered")
        if ev.id == "quit":
            running = False
    hotkey.hotkey_unregister_all()
```

## API

### `hotkey_register(hotkeys: list[HotkeyDef]) -> bool`
Register all hotkeys with the OS. Returns `True` when every combination was accepted. A combination can fail when it is already grabbed by another process or the key name is unrecognised. Successful hotkeys remain active even when `False` is returned.

### `hotkey_unregister(id: str) -> None`
Unregister the hotkey whose `id` matches. No-op when not found.

### `hotkey_unregister_all() -> None`
Unregister every currently registered hotkey.

### `hotkey_poll(timeout_ms: int) -> HotkeyEvent`
Wait up to `timeout_ms` milliseconds for a hotkey event. Returns a `HotkeyEvent` with `id=""` on timeout. Pass `0` to return immediately without blocking.

### `HotkeyDef`
A key combination to register.

- `id: str` — Arbitrary string returned when this combination fires.
- `key: str` — Key name: single letters A–Z, digits 0–9, F1–F12, `Space`, `Enter`, `Tab`, `BackSpace`, `Delete`, `Escape`, `Left`, `Right`, `Up`, `Down`, `Home`, `End`, `PageUp`, `PageDown`, `Insert`.
- `ctrl: bool`, `alt: bool`, `shift: bool`, `win: bool` — Modifier keys. At least one must be `True`.

### `HotkeyEvent`
A hotkey that fired.

- `id: str` — Matches the `HotkeyDef.id` that was registered, or `""` on timeout.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ✅ (requires libX11) |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
