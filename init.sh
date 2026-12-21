#!/usr/bin/env bash


set -euo pipefail

# I - INTIALIZATION OPTIONS

INSTALL=1

for a in "$@"; do
  case $a in
    --no-install) INSTALL=0 ;;
    -h|--help)    sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "not an option: $a" >&2; exit 1 ;;
  esac
done

# II - DIRECTORY STRUCTURE INIT

PROJECT_DIR=$(cd "$(dirname "$0")" && pwd)
ZIP="$PROJECT_DIR/SpeciesTE/URGI_WHEAT.zip"
LIB="$PROJECT_DIR/SpeciesTE/Wheat_URGI_300M_consensusFLC_lib.fa"

# preparation to install tools via sudo
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"

echo "Creating directory structure in $PROJECT_DIR"
mkdir "$PROJECT_DIR"/SpeciesTE
mkdir "$PROJECT_DIR"/TE_DB
mkdir "$PROJECT_DIR"/Results
mkdir "$PROJECT_DIR"/input

if [ -f "$ZIP" ] && [ ! -f "$LIB" ]; then
  if command -v unzip >/dev/null 2>&1; then
    echo "[init] Extracting $ZIP"
    unzip -j -o "$ZIP" -d "$PROJECT_DIR/SpeciesTE"
  else
    echo "[warn] 'unzip' was not found: extract $ZIP by hand into SpeciesTE/ (both files directly inside it)." >&2
  fi
fi

# III - PACKAGE INSTALLATION 
# (limited to sudo for now, plan to expand and extend compatibiliy)

if [ $INSTALL -eq 0 ]; then
  echo "[init] --no-install: skipping package installation"
elif ! command -v apt-get >/dev/null 2>&1; then
  echo "[warn] apt-get not found: install ncbi-blast+ augustus augustus-data bedtools emboss with your package manager." >&2
else
  SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"
  echo "[init] Installing: ncbi-blast+ augustus augustus-data bedtools emboss (sudo password may be requested)"
  $SUDO apt-get install -y ncbi-blast+ augustus augustus-data bedtools emboss
fi

# IV - PERMISSIONS

[ -f "$PROJECT_DIR/genstruct.sh" ] && chmod +x "$PROJECT_DIR/genstruct.sh"
chmod +x "$0"

# V - CHECK TOOLS

echo "[init] Checking tools "
missing=0
for t in makeblastdb blastn blastp blastx blastdbcmd augustus bedtools dotmatcher art; do
  if command -v "$t" >/dev/null 2>&1; then echo "  ok       $t"
  else echo "  MISSING  $t"; missing=1; fi
done

# these are the database files, tgey should be ready even if they're not programms'
for f in SpeciesTE/trep_db_renamed.fasta SpeciesTE/Wheat_URGI_300M_consensusFLC_lib.fa; do
  if [ -f "$PROJECT_DIR/$f" ]; then echo "  ok       $f"
  else echo "  MISSING  $f  (copy it there)"; fi
done

if [ $missing -eq 0 ]; then
  echo "[init] All set. The main annotation pipeline can now be run with genstruct.sh"
else
	echo "[warn] Some items are missing (see above). (note: 'art' is only needed for the final artemis stage.)" >&2
fi
