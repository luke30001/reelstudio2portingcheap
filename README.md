# CheapPorting — ReelStudio2 su OpenCode

Fork del porting Codex (`reelstudio2porting`) per **OpenCode**, isolato e
autosufficiente. Si chiama `cheapporting` per distinguerlo dal porting Codex:
stesso motore, ma ogni reel lo scrive e lo costruisce una sessione di OpenCode,
con i modelli e le chiavi configurati lì (anche quelli economici, come OpenCode
Go).

| Istanza | Harness | Comando | Program home | Data dir | Workspace |
|---|---|---|---|---|---|
| `reelstudio2` | Claude Code | `reelstudio2` | `~/Library/Application Support/ReelStudio2 Program` | `~/Library/Application Support/ReelStudio2` | `~/ReelStudio2` |
| `reelstudio2porting` | Codex | `reelstudio2porting` | `~/Library/Application Support/ReelStudio2Porting Program` | `~/Library/Application Support/ReelStudio2Porting` | `~/ReelStudio2Porting` |
| `cheapporting` | **OpenCode** | `cheapporting` | `~/Library/Application Support/CheapPorting Program` | `~/Library/Application Support/CheapPorting` | `~/CheapPorting` |

## Installare

Serve OpenCode 2.4+ col server in background attivo (`opencode service status`)
e Node 22+.

```sh
sh scripts/install-opencode.sh
cheapporting status
```

Installa programma, comandi `cheapporting` e `cheapporting-mcp`, skill in
`~/.config/opencode/skills/cheapporting`, agente nascosto
`~/.config/opencode/agents/cheapporting-producer.md`, e in `opencode.json` il
server MCP `cheapporting` con i suoi permessi. Toglie da OpenCode l'entry di
`reelstudio2porting`, che resta su Codex (`--keep-porting` per tenerla). Prima
di toccare `opencode.json` ne salva una copia accanto.

## Come funziona

Il motore sa far girare un reel solo su Claude o su Codex. CheapPorting gli
lascia credere di avere Codex: `opencode-porting/bridge/` parla il protocollo
di `codex app-server` e dietro usa il server v2 di OpenCode. I dettagli sono in
`docs/OPENCODE.md`.

## Modelli

```sh
cheapporting models codex                                   # i modelli di OpenCode
cheapporting provider codex --model opencode-go/deepseek-v4.1-flash
cheapporting new "tema" --model opencode-go/qwen4-max       # un reel solo
```

Senza scelta vale il modello di default di OpenCode. In `status` e `provider`
il motore scrive "Codex": è il bridge, non serve nessun account Codex.

## Repo sigillato

Come gli altri: `sh encrypt.sh` richiude tutto in `payload/` con la chiave
(`CHEAPPORTING_KEY`, `~/.cheapporting.key` o `~/.reelstudio2.key`) e
`sh decrypt.sh` lo riapre. Il feed degli aggiornamenti è `cheapporting-feed`
(`sh scripts/publish-porting-release.sh <versione>` pubblica con questi default).
