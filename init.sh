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

# preparation to install tools via sudo
SUDO=""; [ "$(id -u)" -ne 0 ] && SUDO="sudo"

echo "Creating directory structure in $PROJECT_DIR"
mkdir "$PROJECT_DIR"/DatabasesTE
mkdir "$PROJECT_DIR"/TE_DB
mkdir "$PROJECT_DIR"/Results
mkdir "$PROJECT_DIR"/input

cat <<EOF
    $PROJECT_DIR/
    ├── genstruct.sh
    ├── init.sh
    ├── DatabasesTE/   (URGI_WHEAT.zip, the TREP fasta go here)
    ├── TE_DB/         (BLAST TE databases)
    ├── input/         (regions FASTA files)
    └── Results/       (pipeline output)
EOF

if [ -f "$PROJECT_DIR/DatabasesTE/URGI_WHEAT.zip" ]; then
  # skips extraction if library file is already there
  if [ ! -f "$PROJECT_DIR/DatabasesTE/Wheat_URGI_300M_consensusFLC_lib.fa" ]; then
    # install unzip if extraction fails
    command -v unzip >/dev/null 2>&1 || { [ $INSTALL -eq 1 ] && $SUDO apt-get install -y unzip; }
    echo "Extracting URGI_WHEAT.zip"
    unzip -j -o "$PROJECT_DIR/DatabasesTE/URGI_WHEAT.zip" -d "$PROJECT_DIR/DatabasesTE"
  fi
fi

# III - PACKAGE INSTALLATION 
# (limited to sudo for now, plan to expand and extend compatibiliy)


