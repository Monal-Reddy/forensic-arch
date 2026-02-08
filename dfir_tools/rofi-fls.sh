#!/bin/bash
# rofi/dmenu wrapper for The Sleuth Kit fls
# Interactive filesystem enumeration

menu() {
    if command -v rofi >/dev/null; then
        rofi -dmenu -i -p "$1"
    else
        dmenu -i -l 10 -p "$1"
    fi
}

# Select forensic image
image=$(ls | grep -E "\.(dd|img|e01|E01)$" | menu "Select Image")

[ -z "$image" ] && exit 1

# Options
mode=$(printf "Non-Recursive\nRecursive" | menu "Mode")
part=$(printf "Auto\n0\n1\n2\n3\n4" | menu "Partition")

RECUR=""
[ "$mode" = "Recursive" ] && RECUR="-r"

PART=""
[ "$part" != "Auto" ] && PART="-o $part"

TIME=$(date +"%H-%M-%S")
OUT="fls_${image}_${TIME}.txt"

{
echo "[fls wrapper]"
echo "Image: $image"
echo "Time : $TIME"
echo "----------------"
} > "$OUT"

CMD="fls -p -m / $RECUR $PART \"$image\""

eval $CMD >> "$OUT" 2>&1

echo "Done → $OUT" | menu "Complete"

exit 0
