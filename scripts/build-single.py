"""Version « un seul fichier » d'un build portail : moteur 3D et polices intégrés dans index.html.
Usage : python3 scripts/build-single.py <dossier du build (ex. portails/crazygames)> <fichier de sortie>
"""
import base64, sys, os

src, out = sys.argv[1:3]
s = open(os.path.join(src, 'index.html'), encoding='utf-8').read()
b64 = lambda p: base64.b64encode(open(os.path.join(src, p), 'rb').read()).decode()
a = "import * as THREE from './three.module.min.js';"
assert a in s, a
s = s.replace(a, "import * as THREE from 'three';")
imp = '<script type="importmap">{"imports":{"three":"data:text/javascript;base64,%s"}}</script>\n' % b64('three.module.min.js')
i = s.find('<script type="module">'); assert i > 0
s = s[:i] + imp + s[i:]
for f in ['LilitaOne', 'Nunito']:
    u = f'url(fonts/{f}.ttf)'; assert u in s, u
    s = s.replace(u, 'url(data:font/ttf;base64,' + b64(f'fonts/{f}.ttf') + ')')
os.makedirs(os.path.dirname(out) or '.', exist_ok=True)
open(out, 'w', encoding='utf-8').write(s)
print(f'{out} : {len(s) // 1024} Ko')
