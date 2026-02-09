#!/bin/bash
set -e
set -u

if command -v rofi >/dev/null 2>&1; then
    menu() { rofi -dmenu -p "$1"; }
elif command -v dmenu >/dev/null 2>&1; then
    menu() { dmenu -p "$1"; }
else
    echo "rofi or dmenu is required"
    exit 1
fi

command -v istat >/dev/null 2>&1 || {
    echo "istat not found (install sleuthkit)"
    exit 1
}

image=$(ls *.dd *.img 2>/dev/null | menu "Select disk image")
[ -z "${image:-}" ] && exit 0

offset=$(printf "0\n2048\n4096\n" | menu "Partition offset (sectors)")
[ -z "${offset:-}" ] && exit 0

inode=$(menu "Enter inode number (from fls)")
[ -z "${inode:-}" ] && exit 0

outdir="../output/istat"
mkdir -p "$outdir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
outfile="$outdir/istat_${image}_${inode}_${timestamp}.txt"

istat -o "$offset" "$image" "$inode" | tee "$outfile" | menu "istat output (saved)"
