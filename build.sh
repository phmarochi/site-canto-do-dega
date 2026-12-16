#!/bin/sh
# Gera index.html (site) e artifact.html (prévia) a partir de src/
cd "$(dirname "$0")"
FONTS='<link rel="preload" href="/fonts/lora-latin.woff2" as="font" type="font/woff2" crossorigin>
<style>@font-face{font-family:"Lora";font-style:normal;font-weight:400 600;font-display:swap;src:url(/fonts/lora-latin.woff2) format("woff2")}@font-face{font-family:"Lora";font-style:italic;font-weight:400 500;font-display:swap;src:url(/fonts/lora-latin-italic.woff2) format("woff2")}</style>'
{ echo '<title>Chácara Canto do Dêga</title>'; echo '<meta name="claude:viewport-fit-sides" content="cover">'; echo "$FONTS"; cat src/page.html; } > artifact.html
{ cat src/head.html; echo "$FONTS"; awk '/^<style>/{p=1} p&&/^<\/style>/{print; exit} p' src/page.html; echo '</head>'; echo '<body>'; awk 'f{print} /^<\/style>/{f=1}' src/page.html; echo '</body>'; echo '</html>'; } > index.html
