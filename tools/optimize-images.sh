#!/usr/bin/env bash
# Régénère assets/img/ à partir des masters de _src/img/.
#
#   ./tools/optimize-images.sh                 # tout régénérer
#   ./tools/optimize-images.sh nicolas-lab     # seulement les noms cités
#
# Les masters sont recadrés à la main une fois pour toutes ; ce script ne fait
# que redimensionner et encoder, ce qui le rend rejouable à l'identique.
#
# _src/img/ ne contient que les masters effectivement utilisés ci-dessous : les
# logos officiels en vectoriel (EPS) sont retéléchargeables auprès du CNRS et de
# Sorbonne Université, ils n'ont pas à vivre dans le dépôt.
set -euo pipefail
cd "$(dirname "$0")/.."

SRC=_src/img
OUT=assets/img
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
ONLY=" $* "
mkdir -p "$OUT"

command -v ffmpeg >/dev/null || { echo "ffmpeg est nécessaire (encodage AVIF)." >&2; exit 1; }

# Vrai si aucun nom n'est demandé, ou si celui-ci l'est.
voulu () { [[ "$ONLY" == "  " || "$ONLY" == *" $1 "* ]]; }

# encode <image-déjà-redimensionnée.png> <sortie-sans-extension>
# L'AVIF passe par ffmpeg : ImageMagick 7.1.2 ignore -quality dans ce format et
# produit des fichiers dix fois trop lourds.
encode () {
  magick "$1" -define webp:method=6 -quality 80 "$2.webp"
  ffmpeg -y -loglevel error -i "$1" -frames:v 1 \
    -vf "scale=out_color_matrix=bt709:out_range=pc,format=yuv420p" \
    -c:v libaom-av1 -still-picture 1 -crf 30 -cpu-used 4 \
    -color_primaries bt709 -color_trc iec61966-2-1 -colorspace bt709 -color_range pc "$2.avif"
}

# photo <fichier-source> <nom-de-base> <largeurs...>
photo () {
  local src="$SRC/$1" base="$2"; shift 2
  voulu "$base" || return 0
  for w in "$@"; do
    magick "$src" -auto-orient -strip -colorspace sRGB -resize "${w}x" -depth 8 "$TMP/i.png"
    encode "$TMP/i.png" "$OUT/$base-$w"
  done
  echo "  $base : $*"
}

# recadre <fichier-source> <nom-de-base> <LxH+X+Y> <largeurs...>
# Extrait une zone du master, puis redimensionne. Sert aux vignettes de la liste
# de publications (3:2) et aux cartes, où le cadrage centré couperait le sujet.
recadre () {
  local src="$SRC/$1" base="$2" zone="$3"; shift 3
  voulu "$base" || return 0
  for w in "$@"; do
    magick "$src" -auto-orient -strip -colorspace sRGB -crop "$zone" +repage \
      -resize "${w}x" -depth 8 "$TMP/i.png"
    encode "$TMP/i.png" "$OUT/$base-$w"
  done
  echo "  $base (recadré) : $*"
}

# logo <fichier-source> <nom-de-base> [nombre-de-couleurs]
# Les aplats gagnent en PNG quantifié : le logo CNRS fait 1,4 Ko en PNG8
# contre 3,6 Ko en WebP.
logo () {
  voulu "$2" || return 0
  magick "$SRC/$1" -strip -colorspace sRGB -resize x100 -colors "${3:-64}" "$OUT/$2-100.png"
  echo "  $2 : PNG8 100px"
}

echo "Images :"
photo portrait.jpg               portrait               200 400 600
photo nicolas-lab.jpg            nicolas-lab            800 1200
photo backgammon.webp            backgammon             260 520
photo gallery-cell-island.png    gallery-cell-island    600 1200
photo gallery-oscillatoria.png   gallery-oscillatoria   600 1200

# Épithéliums : vue de dessus (fig. 2a du PRX 2021), coupe à petite longueur
# d'onde (thèse 2019, fig. 4.3 en haut), graphe de la fig. 5 du PRX 2021.
photo epithelia-shape.jpg        epithelia-shape        400 800 1200
photo epithelia-section.png      epithelia-section      780
photo epithelia-model.png        epithelia-model        410 820

# Gouttes capteurs : fig. 1B et fig. 10E de l'EPJ E 2026 (CC BY 4.0).
photo droplet-schematic.png      droplet-schematic      480 960
photo droplet-embryo.png         droplet-embryo         400 800
recadre droplet-embryo.png       droplet-embryo-card    665x455+250+770  400 800

# Module de champ : fig. 1A de la prépublication bioRxiv 2026 (CC BY 4.0).
photo field-module.png           field-module           560 1120

# Carte d'inférence de forces : thèse (2019), fig. 5.3, panneau de droite,
# fond gris passé au noir, graduations retirées.
photo force-inference.png        force-inference        400 800 1200

# Vignettes des publications, au format 3:2.
recadre field-module-render.jpg  pub-ferrofluid         1200x800+0+0     180 360
recadre droplet-embryo.png       pub-stress-sensors     570x380+330+837  180 360
recadre epithelia-shape.jpg      pub-epithelia-cover    2048x1365+0+340  180 360
recadre epithelia-thickness.jpg  pub-epithelia-section  1432x955+2800+0  180 360

echo "Logos :"
logo logo-ljp.png   logo-ljp   64
logo logo-cnrs.png  logo-cnrs  64
logo logo-su.png    logo-su    16

# og:image — JPEG obligatoire : les crawlers sociaux ne décodent pas WebP.
# Mise en boîte sur fond noir plutôt que recadrage : en 1,91:1 un recadrage
# centré amputerait le haut et le bas de l'îlot cellulaire.
if voulu og-default; then
magick "$SRC/gallery-cell-island.png" -strip -colorspace sRGB \
  -resize 1200x630 -background black -gravity center -extent 1200x630 \
  -quality 78 -sampling-factor 4:2:0 -interlace JPEG assets/icons/og-default.jpg
echo "  assets/icons/og-default.jpg  $(du -h assets/icons/og-default.jpg | cut -f1)"
fi

echo
echo "Total assets/img : $(du -sh "$OUT" | cut -f1)"
