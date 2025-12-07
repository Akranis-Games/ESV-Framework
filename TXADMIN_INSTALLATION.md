# txAdmin Installation Guide für ESV Framework

Diese Anleitung erklärt, wie du das ESV Framework über txAdmin installierst.

## 📋 Voraussetzungen

- FiveM Server mit txAdmin
- MariaDB 12.X oder SQLite
- Zugriff auf den Server-Ordner

## 🚀 Installation über txAdmin

### Schritt 1: Recipe-Datei hochladen

1. Öffne dein txAdmin Interface
2. Gehe zu **"Resources"** → **"Recipes"**
3. Klicke auf **"Import Recipe"**
4. Lade die `txadmin-recipe.json` Datei hoch

### Schritt 2: Recipe ausführen

1. Wähle das **"ESV - Modern ESX Variant"** Recipe aus
2. Klicke auf **"Install"**

### Schritt 3: Konfiguration

Während der Installation wirst du nach folgenden Informationen gefragt:

#### Datenbank-Konfiguration

**Wenn MariaDB gewählt:**
- **MySQL Host**: `localhost` (oder deine Server-IP)
- **MySQL Benutzer**: Dein Datenbank-Benutzername
- **MySQL Passwort**: Dein Datenbank-Passwort
- **MySQL Datenbank**: `esv` (oder dein gewünschter Name)

**Wenn SQLite gewählt:**
- Keine zusätzliche Konfiguration erforderlich
- Die Datenbank wird automatisch erstellt

#### Framework-Einstellungen

- **Sprache**: Wähle zwischen Deutsch (`de`) oder Englisch (`en`)
- **Identifier-Typ**: Wähle zwischen `license`, `steam` oder `discord`

### Schritt 4: Dependencies installieren

Das Recipe installiert automatisch:
- `ox_lib` - Utility-Bibliothek
- `oxmysql` - MySQL/MariaDB Treiber

Falls diese nicht automatisch installiert werden, installiere sie manuell:

1. Gehe zu **"Resources"** → **"Import"**
2. Importiere:
   - `https://github.com/overextended/ox_lib`
   - `https://github.com/overextended/oxmysql`

### Schritt 5: UI-Framework bauen

Nach der Installation musst du das UI-Framework bauen:

1. Öffne ein Terminal/SSH auf deinem Server
2. Navigiere zum UI-Ordner:
   ```bash
   cd resources/[core]/esv-ui/html
   ```
3. Installiere Dependencies:
   ```bash
   npm install
   ```
4. Baue das UI:
   ```bash
   npm run build
   ```

### Schritt 6: Datenbank-Verbindung prüfen

1. Öffne `resources/[core]/esv-core/shared/config.lua`
2. Überprüfe die Datenbank-Konfiguration:
   ```lua
   Config.Database = {
       type = 'mariadb', -- oder 'sqlite'
       connectionString = 'mysql://user:password@localhost/esv?charset=utf8mb4'
   }
   ```

### Schritt 7: Server starten

1. Gehe zu **"Server"** → **"Start"**
2. Der Server startet automatisch mit allen ESV-Modulen
3. Die Datenbank-Migrationen werden beim ersten Start automatisch ausgeführt

## 🔧 Manuelle Konfiguration

Falls du die Konfiguration manuell anpassen möchtest:

### server.cfg

Die `server.cfg` wird automatisch aktualisiert. Du kannst sie manuell bearbeiten:

```cfg
# ESV Core Resources
ensure esv-core
ensure esv-ui

# ESV Core Modules
ensure esv-inventory
ensure esv-jobs
# ... weitere Module
```

### Framework-Config

Bearbeite `resources/[core]/esv-core/shared/config.lua`:

```lua
Config.Framework = {
    identifier = 'license',
    locale = 'de',
    enableDebug = false
}
```

## ✅ Installation überprüfen

Nach dem Start des Servers solltest du folgende Meldungen in der Konsole sehen:

```
[ESV] Core Framework starting...
[ESV] Core Framework initialized
[ESV UI] UI Framework client starting...
[ESV UI] UI Framework client initialized
```

## 🐛 Fehlerbehebung

### Datenbank-Verbindungsfehler

**Problem**: `MySQL connection failed`

**Lösung**:
1. Überprüfe die Datenbank-Credentials in `config.lua`
2. Stelle sicher, dass MariaDB/MySQL läuft
3. Überprüfe Firewall-Einstellungen
4. Teste die Verbindung mit einem MySQL-Client

### Module laden nicht

**Problem**: `Resource esv-xxx failed to start`

**Lösung**:
1. Überprüfe die `server.cfg` auf korrekte `ensure`-Reihenfolge
2. Stelle sicher, dass alle Dependencies installiert sind
3. Überprüfe die Konsolen-Ausgabe auf spezifische Fehler
4. Überprüfe die `fxmanifest.lua` Dateien auf Syntax-Fehler

### UI lädt nicht

**Problem**: UI-Fenster öffnen sich nicht

**Lösung**:
1. Stelle sicher, dass `npm run build` erfolgreich war
2. Überprüfe die Browser-Konsole auf JavaScript-Fehler
3. Überprüfe die NUI-Pfade in den `fxmanifest.lua` Dateien

### Dependencies fehlen

**Problem**: `ox_lib` oder `oxmysql` nicht gefunden

**Lösung**:
1. Installiere die Dependencies manuell über txAdmin
2. Stelle sicher, dass sie vor `esv-core` geladen werden
3. Überprüfe die `server.cfg` auf korrekte Reihenfolge

## 📝 Nach der Installation

### Erste Schritte

1. **Admin-Rechte setzen**
   
   Bearbeite `server.cfg` und füge deine Identifier hinzu:
   ```cfg
   add_principal identifier.fivem:DEINE_ID group.admin
   add_principal identifier.discord:DEINE_ID group.admin
   ```

2. **Datenbank-Migrationen**
   
   Die Migrationen werden automatisch beim ersten Start ausgeführt. Überprüfe die Datenbank auf erstellte Tabellen:
   - `users`
   - `characters`
   - `items`
   - `jobs`
   - `job_grades`

3. **Standard-Items hinzufügen**
   
   Items werden automatisch beim ersten Start registriert. Du kannst weitere Items in `resources/[scripts]/esv-inventory/server/items.lua` hinzufügen.

4. **Jobs konfigurieren**
   
   Jobs werden automatisch registriert. Du kannst sie in den jeweiligen Job-Modulen anpassen.

## 🔄 Updates

Um das Framework zu aktualisieren:

1. Gehe zu **"Resources"** → **"Recipes"**
2. Wähle **"ESV - Modern ESX Variant"**
3. Klicke auf **"Update"**
4. Folge den Anweisungen

## 📞 Support

Bei Problemen:
1. Überprüfe die Konsolen-Ausgabe
2. Überprüfe die Log-Dateien
3. Erstelle ein Issue auf GitHub
4. Kontaktiere den Support

## 🎉 Fertig!

Dein ESV Framework sollte jetzt vollständig installiert und einsatzbereit sein!

**Viel Spaß mit ESV!**

