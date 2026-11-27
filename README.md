# ReelStudio2PortingCheap — porting su OpenCode con modelli cheap (repo sigillato)

Porting completo, isolato e autosufficiente di **ReelStudio2** per **OpenCode** con **modelli cheap** (Experiential Labs + OpenRouter: `deepseek-v4.1-flash`, `minimax-m3`, `qwen3.6-flash`, `grok-code-fast-1`, `gemini-3.5-flash`, `openrouter/google/gemini-2.5-flash`), separato da `reelstudio2` (Claude) e da `reelstudio2porting` (Codex).

Tutto il contenuto sensibile (motore, stili, istruzioni estratte, chiavi, bridge cheap, server MCP OpenCode, skill, documentazione) sta in `payload/`, cifrato AES-256 con la chiave fuori da GitHub.

## Sbloccare e installare

Serve la chiave (stessa di `reelstudio2` in `~/.reelstudio2.key`, oppure `~/.reelstudio2portingcheap.key` / `REELSTUDIO2PORTINGCHEAP_KEY`). Poi:

```sh
git clone https://github.com/luke30001/reelstudio2portingcheap.git
cd reelstudio2portingcheap
sh decrypt.sh
sh scripts/install-opencode.sh
reelstudio2portingcheap status
```

`scripts/install-opencode.sh` installa:
- il programma autonomo in `~/Library/Application Support/ReelStudio2PortingCheap Program`
- i comandi `~/.local/bin/reelstudio2portingcheap` e `~/.local/bin/reelstudio2portingcheap-mcp`
- il bridge JSON-RPC cheap `opencode-porting/bridge/cheap-codex-rpc.mjs` (Experiential Labs / OpenRouter)
- il server MCP `reelstudio2portingcheap` + permessi in `~/.config/opencode/opencode.json` (`11` tool `reelstudio2portingcheap_*`)
- la skill `~/.config/opencode/skills/reelstudio2portingcheap`, il subagent `~/.config/opencode/agents/reelstudio2portingcheap.md` e lo slash command `/reelstudio2portingcheap`
- la conferma del bridge cheap e il modello di default (`deepseek-v4.1-flash`) solo in `ReelStudio2PortingCheap`

## Aggiornare e richiudere

```sh
git pull
sh decrypt.sh
sh scripts/install-opencode.sh
```

Dopo modifiche locali:

```sh
sh encrypt.sh
git add README.md decrypt.sh encrypt.sh .gitignore payload.index payload/
git commit -m "Aggiorna payload"
git push
```

Dettagli completi in `docs/OPENCODE.md` e `docs/README.md` (dopo `decrypt.sh`).
