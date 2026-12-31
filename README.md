# orca-mods

Eigene UI-Mods und Patches für [stablyai/orca](https://github.com/stablyai/orca).

## Enthaltene Mods

### `composer-status-bar` (`patches/composer-status-bar.patch`)

Fügt eine kompakte Statusleiste direkt über dem Native-Chat-Composer hinzu:

- **Model-Pill** (aktuelles Modell + Provider-Farbpalette)
- **Effort-Pill** (Reasoning-Effort-Anzeige mit Balken)
- **Context-Usage-Pill** (Kontextfenster-Auslastung inkl. Prompt-Cache-Tokens & Cache-Countdown)
- **Usage-Limit-Pill** (Provider-Rate-Limits)

**Enthaltene Dateien:**
- Geändert:
  - `src/renderer/src/components/native-chat/composer/editor/NativeChatComposerField.tsx`
  - `src/shared/agent-session/conversation-context/structured-agent-session-context-usage.ts`
  - `src/shared/native-chat/native-chat-context-usage-summary.ts`
- Neu:
  - `src/renderer/src/components/native-chat/composer/controls/NativeChatComposerStatusBar.tsx`
  - `src/renderer/src/components/native-chat/composer/controls/NativeChatComposerStatusBarPills.tsx`
  - `src/renderer/src/components/native-chat/composer/controls/NativeChatComposerModelStatusPill.tsx`
  - `src/renderer/src/components/native-chat/composer/controls/native-chat-composer-status-bar-model.ts`
  - `src/renderer/src/components/native-chat/composer/controls/native-chat-composer-status-bar-model.test.ts`
  - `src/renderer/src/components/native-chat/composer/controls/native-chat-composer-effort-bars.ts`
  - `src/renderer/src/components/native-chat/composer/controls/native-chat-composer-status-bar.css`

Getestet auf Upstream-Commit: siehe `patches/composer-status-bar.base-commit`.

## Anwendung

1. Upstream-Orca klonen (oder vorhandenen Checkout verwenden):
   ```bash
   git clone https://github.com/stablyai/orca.git
   ```
2. Patch anwenden (optional direkt mit Build):
   ```bash
   ./apply.sh /pfad/zu/orca
   # oder direkt bauen:
   ./apply.sh /pfad/zu/orca --build
   ```
3. Patch wieder rückgängig machen:
   ```bash
   ./apply.sh /pfad/zu/orca --revert
   ```

## Patch aktualisieren

Wenn du die Mod in deinem lokalen Orca-Checkout weiterentwickelt hast, kannst du den Patch ohne dein Orca-Working-Tree zu verändern neu exportieren:

```bash
./export.sh /pfad/zu/orca
```
