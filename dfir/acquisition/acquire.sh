#!/bin/bash

echo "=============================="
echo " DFIR Evidence Acquisition"
echo "=============================="
echo

# ---- Case setup ----
read -p "Enter case name (example: case001): " CASE

BASE_DIR="$CASE"
EVIDENCE_DIR="$BASE_DIR/evidence"
HASH_DIR="$BASE_DIR/hashes"
LOG_DIR="$BASE_DIR/logs"
LOGFILE="$LOG_DIR/acquisition.log"

mkdir -p "$EVIDENCE_DIR" "$HASH_DIR" "$LOG_DIR"

echo "Case created: $CASE" | tee -a "$LOGFILE"
echo "Timestamp: $(date)" | tee -a "$LOGFILE"
echo | tee -a "$LOGFILE"

# ---- Source selection ----
read -p "Enter source block device (example: /dev/loop0): " SOURCE

# Safeguard 1: Block system disk
if [ "$SOURCE" = "/dev/sda" ]; then
    echo "ERROR: /dev/sda is usually the system disk. Acquisition blocked." | tee -a "$LOGFILE"
    exit 1
fi

# Safeguard 2: Validate block device
if [ ! -b "$SOURCE" ]; then
    echo "ERROR: $SOURCE is not a valid block device." | tee -a "$LOGFILE"
    exit 1
fi

# ---- Output selection ----
read -p "Enter output image name (example: disk.img): " OUTPUT

# Safeguard 3: Block paths in output name
if [[ "$OUTPUT" == *"/"* ]]; then
    echo "ERROR: Output name must not contain path separators (/)." | tee -a "$LOGFILE"
    exit 1
fi

OUTPUT_PATH="$EVIDENCE_DIR/$OUTPUT"
HASHFILE="$HASH_DIR/${OUTPUT}.sha256"

# Safeguard 4: Prevent overwrite
if [ -f "$OUTPUT_PATH" ]; then
    echo "ERROR: Output image already exists. Refusing to overwrite evidence." | tee -a "$LOGFILE"
    exit 1
fi

# ---- Summary ----
echo | tee -a "$LOGFILE"
echo "Acquisition Summary:" | tee -a "$LOGFILE"
echo " Case name   : $CASE" | tee -a "$LOGFILE"
echo " Source disk : $SOURCE" | tee -a "$LOGFILE"
echo " Output file : $OUTPUT_PATH" | tee -a "$LOGFILE"
echo " Hash file   : $HASHFILE" | tee -a "$LOGFILE"
echo | tee -a "$LOGFILE"

read -p "Type YES to begin acquisition: " CONFIRM

if [ "$CONFIRM" != "YES" ]; then
    echo "Acquisition cancelled by user." | tee -a "$LOGFILE"
    exit 1
fi

# ---- Acquisition ----
echo | tee -a "$LOGFILE"
echo "Starting acquisition at $(date)" | tee -a "$LOGFILE"

sudo dcfldd if="$SOURCE" of="$OUTPUT_PATH" hash=sha256 hashlog="$HASHFILE" | tee -a "$LOGFILE"

echo "Acquisition completed at $(date)" | tee -a "$LOGFILE"
echo "Forensic image and hash successfully created." | tee -a "$LOGFILE"
