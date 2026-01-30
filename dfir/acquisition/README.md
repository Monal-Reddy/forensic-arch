# DFIR Acquisition

This module provides a simple and safe disk acquisition workflow using `dcfldd`.
It is designed to reduce human error during forensic evidence collection.

The script guides the user through case creation, source selection, and
forensic imaging while enforcing safeguards to protect evidence integrity.

## What it does
- Creates a case-based directory structure
- Acquires a bit-for-bit disk image
- Generates a SHA256 hash during acquisition
- Logs acquisition details for traceability

## Safety features
- Requires explicit user confirmation
- Blocks acquisition from the system disk (`/dev/sda`)
- Validates that the source is a block device
- Prevents overwriting existing evidence files

## Output
Each acquisition creates a case directory:

```
case_name/
├── evidence/
├── hashes/
└── logs/
```

