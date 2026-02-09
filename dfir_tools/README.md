# DFIR Tools

## rofi-fls.sh
Menu driven wrapper for The Sleuth Kit `fls`.

Features
- rofi GUI with dmenu fallback  
- interactive image selection  
- recursive listing option  
- partition offset  
- automatic logging  
- read-only triage

## rofi-istat.sh
Menu driven wrapper for The Sleuth Kit `istat`.

Features
- rofi GUI with dmenu fallback  
- guided inode-based metadata inspection  
- interactive disk image selection  
- partition offset support  
- automatic output logging  
- read-only forensic analysis  

Intended to be used after `fls` to inspect inode-level
file metadata without mounting the disk image.
