# Receiving events

## `hotkey_poll(timeout_ms: int) -> HotkeyEvent`

Waits up to `timeout_ms` milliseconds for a hotkey. It returns as soon as one arrives.

- `HotkeyEvent.id` is the `id` of the `HotkeyDef` that fired.
- `id` is `""` when nothing arrived in time, or when the hotkey that fired is no longer registered.
- `0` checks without waiting. Negative values are treated as `0`.

Call it on the thread that [registered](registering.md) the hotkeys.

## Event loop

This loop handles two hotkeys and gives up after about 30 seconds without the quit combination:

```tigr
import hotkey

def main() -> None:
    defs: list[hotkey.HotkeyDef] = [
        hotkey.HotkeyDef(id="save", key="J", ctrl=True, alt=True, shift=True),
        hotkey.HotkeyDef(id="quit", key="K", ctrl=True, alt=True, shift=True),
    ]
    if not hotkey.hotkey_register(defs):
        print("could not register the hotkeys")
        hotkey.hotkey_unregister_all()
        return
    for _ in range(60):
        ev: hotkey.HotkeyEvent = hotkey.hotkey_poll(500)
        if ev.id == "save":
            print("save")
        if ev.id == "quit":
            print("quit")
            break
    hotkey.hotkey_unregister_all()

main()
```

Events are only picked up while you poll. If several hotkeys are pressed between two polls, see the [queued events limitation](troubleshooting.md#queued-events-are-delivered-late).
