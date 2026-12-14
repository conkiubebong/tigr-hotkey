# Platforms and troubleshooting

## Platforms

| Target | Status |
|---|---|
| Windows x64 | Supported. |
| Linux x64 | Not supported. The program builds, then stops at run time with `trap: native DLL calls (@extern) are not supported on Linux`. |
| Other targets | Not supported. |

`hotkey/_linux.tg` is a placeholder whose functions do nothing. `hotkey/__init__.tg` does not import it.

## Queued events are delivered late

If two or more hotkeys are pressed before you call `hotkey_poll`, the next call returns the oldest one, but the calls after it return `""` even though events are still queued. A queued event is returned only after another hotkey press wakes the poll, so ids arrive late and in order.

Poll continuously with little work between calls to make this unlikely. If a handler is slow, do not assume that the next id is the key that was just pressed.

## `hotkey_register` returns `False`

- The combination is already registered by another program, or earlier by yours.
- The key name is not in the [key list](registering.md#key-names).

Other hotkeys from the same call may still be active. Call `hotkey_unregister_all()` if you want to start over.

## Registration succeeds but nothing arrives

- Poll on the same thread that registered.
- Keep calling `hotkey_poll`; nothing is delivered through callbacks.
- Another program may intercept the keys before Windows matches the hotkey. Try a different combination.
