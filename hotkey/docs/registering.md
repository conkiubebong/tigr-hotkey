# Registering hotkeys

```tigr
import hotkey

def main() -> None:
    defs: list[hotkey.HotkeyDef] = [
        hotkey.HotkeyDef(id="save", key="J", ctrl=True, alt=True, shift=True),
        hotkey.HotkeyDef(id="quit", key="k", ctrl=True, alt=True, shift=True),
    ]
    if not hotkey.hotkey_register(defs):
        print("at least one hotkey was rejected")
    hotkey.hotkey_unregister("save")
    hotkey.hotkey_unregister_all()

main()
```

## `HotkeyDef`

`HotkeyDef(id, key, ctrl=False, alt=False, shift=False, win=False)`

| Field | Meaning |
|---|---|
| `id` | Your own string, returned in `HotkeyEvent.id` when the combination fires. |
| `key` | A key name from the list below. |
| `ctrl`, `alt`, `shift`, `win` | Modifier keys that must be held. |

The module does not require a modifier: it passes your choice to `RegisterHotKey`. A hotkey without a modifier takes that key away from other programs while it is registered, so use at least one.

Auto-repeat is always suppressed (`MOD_NOREPEAT`): holding the combination fires once.

## Key names

| Keys | Names |
|---|---|
| Letters | `A` to `Z` (lower case is accepted too) |
| Digits | `0` to `9` |
| Function keys | `F1` to `F12` |
| Editing | `Space`, `Enter`, `Tab`, `BackSpace`, `Delete`, `Insert`, `Escape` |
| Navigation | `Left`, `Right`, `Up`, `Down`, `Home`, `End`, `PageUp`, `PageDown` |

Apart from single letters, names are case-sensitive: `space` and `f1` are not recognised.

## `hotkey_register(hotkeys: list[HotkeyDef]) -> bool`

Registers each entry in order and returns `True` only when all of them were accepted. An entry is rejected when its key name is unknown, or when Windows refuses the combination (for example because it is already registered, by this program or another one).

A `False` result does not roll anything back: the accepted entries stay active. The return value does not say which entry failed. Register one at a time if you need to know:

```tigr
import hotkey

def main() -> None:
    for name in ["J", "K", "NoSuchKey"]:
        d = hotkey.HotkeyDef(id=name, key=name, ctrl=True, alt=True, shift=True)
        print(name, hotkey.hotkey_register([d]))
    hotkey.hotkey_unregister_all()

main()
```

## Unregistering

- `hotkey_unregister(id: str) -> None` removes the first active hotkey with that `id`. Unknown ids are ignored. Ids are not checked for duplicates, so keep them unique.
- `hotkey_unregister_all() -> None` removes every hotkey registered through this module.

## Threads

Windows delivers hotkey messages to the thread that registered them. Register, poll and unregister on the same thread.

Next: [Receiving events](events.md).
