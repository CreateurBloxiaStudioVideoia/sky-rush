#!/usr/bin/env bash
# Fabrique un zip prêt à envoyer par portail de jeux web.
# Usage : SR_GD_ID=<id GameDistribution> SR_GM_ID=<id GameMonetize> bash scripts/build-portals.sh <dossier de sortie>
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)"; OUT="${1:-$SRC/portails}"
GD="${SR_GD_ID:-}"; GM="${SR_GM_ID:-}"
rm -rf "$OUT" && mkdir -p "$OUT"
for pf in crazygames playgama gamedistribution gamemonetize itch; do
  d="$OUT/$pf"; mkdir -p "$d/fonts"
  cp "$SRC/www/index.html" "$SRC/www/three.module.min.js" "$d/"; cp "$SRC"/www/fonts/*.ttf "$d/fonts/"
  python3 - "$d/index.html" "$pf" "$GD" "$GM" <<'PY'
import sys,re
p,pf,gd,gm=sys.argv[1:5]
s=open(p,encoding='utf-8').read()
a="window.SR_PLATFORM=window.SR_PLATFORM||'web';"
assert a in s,"repère SR_PLATFORM introuvable"
plat='web' if pf=='itch' else pf
s=s.replace(a,f"window.SR_PLATFORM='{plat}';")
if gd: s=s.replace("window.SR_GD_ID=window.SR_GD_ID||'';",f"window.SR_GD_ID='{gd}';")
if gm: s=s.replace("window.SR_GM_ID=window.SR_GM_ID||'';",f"window.SR_GM_ID='{gm}';")
s=re.sub(r'<meta name="claude:search"[^>]*>\n?','',s)          # balise réservée à l'aperçu Claude
s=s.replace("<title>Sky Rush</title>","<title>Sky Rush</title>\n<meta name=\"description\" content=\"Sky Rush – blocky parkour over lava through an autumn forest!\">")
if pf=='crazygames':
    s=s.replace(f"<script>window.SR_PLATFORM='{plat}';",'<script src="https://sdk.crazygames.com/crazygames-sdk-v3.js"></script>\n<script>window.SR_PLATFORM=\'crazygames\';',1)
if pf=='playgama':
    s=s.replace("<head>",'<head>\n<script src="https://bridge.playgama.com/v2/stable/playgama-bridge.js"></script>',1)
assert 'fonts.googleapis.com' not in s and '__sr=' in s
open(p,'w',encoding='utf-8').write(s)
PY
  if [ "$pf" = playgama ]; then printf '{\n  "advertisement": {\n    "minimumDelayBetweenInterstitial": 60\n  }\n}\n' > "$d/playgama-bridge-config.json"; fi
  (cd "$d" && zip -qr "../SkyRush-$pf.zip" .)
  echo "OK : SkyRush-$pf.zip ($(du -h "$OUT/SkyRush-$pf.zip" | cut -f1))"
done
