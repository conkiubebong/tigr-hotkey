# Module map

## Capabilities

Distribution `tigr_hotkey` exposes `import hotkey`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Register global hotkeys | `hotkey_register(hotkeys)` | windows-x64 |
| Unregister by id | `hotkey_unregister(id)` | windows-x64 |
| Unregister all | `hotkey_unregister_all()` | windows-x64 |
| Poll for hotkey events | `hotkey_poll(timeout_ms)` | windows-x64 |
| Key name to VK code | `hotkey._win.vk_of(key)` | windows-x64 |

## Source ownership

Paths are relative to the repository root.

- `hotkey/__init__.tg` — public types (`HotkeyDef`, `HotkeyEvent`) and API
- `hotkey/_win.tg` — Windows user32 declarations, VK mapping, low-level poll
- `hotkey/_linux.tg` — Linux stub (not wired up; see file for porting notes)
- `hotkey/docs/` — user documentation
- `tests/test_hotkey.tg` — tests, run with `tests/run_tests.ps1`

## Dependencies

- `mem` (Tigr builtin) — memory allocation for MSG struct buffer
- No third-party module dependencies.
