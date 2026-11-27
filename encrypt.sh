#!/bin/sh
# Richiude il repo nei pezzi cifrati. Da rilanciare dopo ogni modifica.
#
#   sh encrypt.sh
#
# Chiave cercata in ordine: REELSTUDIO2PORTINGCHEAP_KEY, REELSTUDIO2_KEY,
# ~/.reelstudio2portingcheap.key, ~/.reelstudio2.key.
set -eu
cd "$(dirname "$0")"

KEY=${REELSTUDIO2PORTINGCHEAP_KEY:-${REELSTUDIO2_KEY:-}}
if [ -z "$KEY" ]; then
  if [ -f "$HOME/.reelstudio2portingcheap.key" ]; then
    KEY=$(cat "$HOME/.reelstudio2portingcheap.key")
  elif [ -f "$HOME/.reelstudio2.key" ]; then
    KEY=$(cat "$HOME/.reelstudio2.key")
  else
    echo "manca la chiave: crea ~/.reelstudio2portingcheap.key o ~/.reelstudio2.key, oppure esporta REELSTUDIO2PORTINGCHEAP_KEY"
    exit 1
  fi
fi
export KEY

ITEMS="agent-skill bin opencode-porting config custom-styles docs extracted legacy-install NOTICE LICENSE CONTRIBUTING.md scripts server versions current install.json package.json update.json"
REDUCIBLES=
for i in $ITEMS; do [ -e "$i" ] && REDUCIBLES="$REDUCIBLES $i"; done

OUT=payload
TMP=payload.tmp
rm -rf "$TMP" "$OUT"
mkdir -p "$TMP"

: >"$TMP/index"

for item in $REDUCIBLES; do
  salt=$(printf '%s' "$item" | shasum -a 256 | cut -c1-32)
  base="$TMP/$(printf '%s' "$item" | tr '/' '_')"
  COPYFILE_DISABLE=1 tar -cf - --exclude .git "$item" 2>/dev/null |
    gzip -n -c |
    openssl enc -aes-256-cbc -pbkdf2 -iter 200000 -nosalt -S "$salt" -pass env:KEY -out "$base.enc"
  parts=0
  split -a 3 -d -b 80m "$base.enc" "$base.enc.p"
  rm -f "$base.enc"
  for p in "$base.enc.p"*; do parts=$((parts + 1)); done
  sha=$(cat "$base.enc.p"* | shasum -a 256 | cut -d' ' -f1)
  printf '%s\t%s\t%s\n' "$item" "$parts" "$sha" >>"$TMP/index"
done

mkdir -p "$OUT"
mv "$TMP"/*.enc.p* "$OUT"/
mv "$TMP/index" payload.index
rmdir "$TMP"

for f in "$OUT"/*; do
  n=$(basename "$f")
  grep -q "$(printf '%s' "$n" | sed 's/\.enc\.p.*//; s/_/\//g')" payload.index 2>/dev/null || rm -f "$f"
done

parts=$(ls "$OUT" | wc -l | tr -d ' ')
echo "scritti $parts pezzi, $(du -ch "$OUT" | tail -1 | cut -f1) in totale"
shasum -a 256 payload.index | awk '{print "indice " substr($1,1,16)}'
