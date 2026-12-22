# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Körinstruktioner

### 1. Logganalys
Kör scriptet från projektroten: 

```bash
bash scripts/analyze-log.sh
```

Skriptet läser `logs/database.log` och sparar alla rader med loggnivå ERROR i `reports/errors.txt`. Rapporten skrivs över vid varje körning.

### 2.  

Komplettera denna del med instruktioner för dina egna skript och playbooks under kursen.
Kör kommandon från projektets rotkatalog om inget annat anges.

Publicera aldrig autentiseringsuppgifter, känslig information eller verkliga personuppgifter.
