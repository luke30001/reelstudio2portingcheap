# ReelStudio2PortingCheap — porting su OpenCode con modelli cheap (repo sigillato)

Porting completo, isolato e autosufficiente di **ReelStudio2** per **OpenCode** con **modelli cheap** (OpenCode Go + OpenRouter: `deepseek-v4.1-flash`, `minimax-m3`, `qwen3.6-flash`, `grok-code-fast-1`, `gemini-3.5-flash`, `openrouter/google/gemini-2.5-flash`), separato da `reelstudio2` (Claude) e da `reelstudio2porting` (Codex).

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
- il bridge JSON-RPC cheap `opencode-porting/bridge/cheap-codex-rpc.mjs` (OpenCode Go / OpenRouter)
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

## Aggiornamenti automatici (mai più il feed del fornitore)

Il feed del fornitore, dalla 1.9.34, distribuisce le build ReelFactory, che
pretendono l'abbonamento attivo. Qui non si usa più: `install.json` punta a un
feed nostro, sul repo pubblico `luke30001/reelstudio2`, che resta sul motore
`1.9.32` standalone (nessun account). La release del feed si chiama
`cheap-feed` e non va cancellata.

Pubblicare una versione è un comando:

```sh
sh scripts/publish-porting-release.sh 1.9.33
```

Crea la release `cheap-v<versione>` con il pacchetto cifrato del motore (circa
230 MB) e riscrive `program-feed.txt` in `cheap-feed`, che il motore legge. Il
confronto guarda solo i primi tre numeri: ogni pubblicazione deve alzare il
terzo (lo script lo impone). Lo SHA-256 e la dimensione finiscono nel feed e
vengono verificati a ogni installazione; l'ancora Node resta `nodejs.org`.

Repo e release sono pubblici ma il **codice viaggia cifrato**: il `.tar.gz.enc`
si apre solo con la chiave condivisa (`~/.reelstudio2.key`), che il motore usa
da solo dopo il download. Lo SHA-256 nel feed è quello del file cifrato.
