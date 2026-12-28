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
Kör skriptet från projektroten: 

```bash
bash scripts/analyze-log.sh
# Eller ange argument
bash scripts/analyze-log.sh logs/demo.log
```

Skriptet läser `logs/database.log` om inte en annan fil anges som argument.
Alla rader med loggnivå "ERROR" sparas i `reports/errors.txt`. Rapporten skrivs över vid varje körning. Felmeddelande visas och skriptet avslutas med felkod 1 om filen inte hittas eller inte kan läsas.

### 2. Backup och konfiguration  
Kör skriptet från projektroten:

```bash
bash scripts/configure.sh
# Eller ange argument:
bash scripts/configure.sh <konfigurationsfil> <true|false>
```
Skriptet ändrar `backup_enabled` i `config/database.conf` till `true` om inga argument anges.
Innan en ändring sparas en kopia i `backups/database-before.conf`. Om värdet redan är rätt ändras ingenting. Felmeddelande visas och skriptet avslutas med felkod 1 vid ogiltigt värde, om filen inte kan läsas eller ändras, eller om `backup_enabled` inte finns exakt en gång. 

### Test
Testerna nedan visar att skriptet inte ändrar i onödan och att det stoppar vid ogiltigt värde, saknad fil och saknad rad.
![Testkörning av configure.sh](imagess/test_config.png)
