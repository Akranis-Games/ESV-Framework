# ESV - Modern ESX Variant

Eine moderne, vollständig selbst entwickelte ESX-Variante für FiveM mit über 100 Modulen.

![ESV](https://img.shields.io/badge/ESV-1.0.0-blue)
![FiveM](https://img.shields.io/badge/FiveM-Ready-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

## 🚀 Features

- **Modernes Framework**: Vollständig neu entwickeltes ESX-ähnliches Framework
- **100+ Module**: Über 100 selbst entwickelte Module für ein vollständiges Roleplay-Erlebnis
- **React UI**: Moderne React-basierte Benutzeroberflächen mit Vite
- **Design-System**: Schwarz/Grau-Farbschema mit Neon-Borders (keine Effekte)
- **Datenbank-Support**: MariaDB 12.X und SQLite Unterstützung
- **TypeScript Ready**: Vorbereitet für TypeScript-Integration
- **Modulares System**: Jedes Modul ist eigenständig und erweiterbar

## 📋 Voraussetzungen

- FiveM Server
- MariaDB 12.X oder SQLite
- ox_lib
- oxmysql

## 🔧 Installation

1. **Repository klonen**
   ```bash
   git clone https://github.com/dein-username/esv-framework.git
   cd esv-framework
   ```

2. **Datenbank konfigurieren**
   
   Bearbeite `resources/[core]/esv-core/shared/config.lua`:
   ```lua
   Config.Database = {
       type = 'mariadb', -- oder 'sqlite'
       connectionString = 'mysql://user:password@localhost/esv?charset=utf8mb4'
   }
   ```

3. **Server-Konfiguration**
   
   Bearbeite `server.cfg` und passe die Datenbank-Verbindung an:
   ```cfg
   set mysql_connection_string "mysql://user:password@localhost/esv?charset=utf8mb4"
   ```

4. **Dependencies installieren**
   
   Für das UI-Framework:
   ```bash
   cd resources/[core]/esv-ui/html
   npm install
   npm run build
   ```

5. **Server starten**
   
   Starte deinen FiveM Server - alle Ressourcen werden automatisch geladen.

## 📦 Module-Übersicht

### Core-Module (10)
- `esv-inventory` - Modernes Inventar-System
- `esv-jobs` - Job-System mit verschiedenen Berufen
- `esv-vehicles` - Fahrzeug-System mit Spawn/Management
- `esv-shops` - Shop-System (Waffen, Kleidung, Supermarkt, etc.)
- `esv-bank` - Bank-System mit Konten und Transaktionen
- `esv-housing` - Immobilien-System
- `esv-phone` - Modernes Handy-System
- `esv-clothing` - Kleidungs-System
- `esv-identity` - Charakter-Erstellung und Identität
- `esv-admin` - Admin-Panel und Tools

### Wirtschaft & Jobs (15)
- Polizei, Rettungsdienst, Mechaniker, Taxi, LKW-Fahrer, Fischer, Bergarbeiter, Bauer, Reporter, Anwalt, Immobilienmakler, Bankangestellter, Restaurant, Lieferant, Müllmann

### Fahrzeuge & Transport (8)
- Fahrzeug-Sperren, Schlüssel, Tankstellen, Abschlepphof, Vermietung, Fahrzeug-Menü, Tempomat, Geschwindigkeitsbegrenzer

### Shops & Handel (12)
- Supermarkt, Waffenladen, Bekleidungsgeschäft, Juwelier, Friseur, Tattoo-Studio, Apotheke, Baumarkt, Elektronik-Laden, Pfandhaus, Schwarzmarkt, Handwerk-System

### Immobilien & Wohnen (6)
- Wohnungs-Inneneinrichtung, Lagerung, Garage, Kleiderschrank, Wohnungsschlüssel, Mietzahlungen

### Kommunikation & Social (8)
- Kontakte, Nachrichten, Anrufe, Handy-Apps, Kamera, Banking-App, Funkgerät, Twitter-ähnliche App

### Bank & Finanzen (5)
- Geldautomaten, Konten-Verwaltung, Überweisungen, Kredite, Kreditkarten

### Charakter & Customization (7)
- Charakter-Erstellung, Skin-System, Gesichts-Customization, Haare, Accessoires, Outfit-System, Geschlecht-Auswahl

### Admin & Moderation (8)
- Admin-Menü, Teleportation, Noclip, Fahrzeug-Spawn, Spieler-Verwaltung, Item-Verwaltung, Wetter-Kontrolle, Zeit-Kontrolle

### Legal & Illegal (10)
- Verhaftung, Gefängnis, Beschlagnahmung, Gerichtssystem, Drogen-System, Raub-System, Heist-System, Gang-System, Illegaler Handel, Fahndungssystem

### Zusätzliche Features (11)
- Wetter-System, Zeit-System, Tod-System, Krankenhaus, Rechnungs-System, Gesellschaften, Boss-Menü, Garage-System, Kofferraum, Handschuhfach, Anschnall-System

## 🎨 UI-Design

Das ESV UI-Framework verwendet ein modernes Design-System:

- **Hintergrund**: `#0a0a0a` (Schwarz)
- **Sekundär**: `#1a1a1a`, `#2a2a2a` (Grautöne)
- **Neon-Borders**: `#00ffff` (Cyan), `#ff00ff` (Magenta), `#00ff00` (Grün)
- **Keine Effekte**: Keine Blur, Shadows oder Animationen für ein cleanes Design

## 📁 Projektstruktur

```
[ESV]/
├── resources/
│   ├── [core]/
│   │   ├── esv-core/          # Haupt-Framework
│   │   └── esv-ui/            # UI-Framework
│   └── [scripts]/
│       ├── esv-inventory/      # Inventar
│       ├── esv-jobs/           # Jobs
│       ├── esv-vehicles/       # Fahrzeuge
│       └── ...                 # Weitere 90+ Module
├── server.cfg                  # Server-Konfiguration
└── README.md                   # Diese Datei
```

## ⚙️ Konfiguration

### Datenbank

ESV unterstützt sowohl MariaDB 12.X als auch SQLite:

**MariaDB:**
```lua
Config.Database = {
    type = 'mariadb',
    connectionString = 'mysql://user:password@localhost/esv?charset=utf8mb4'
}
```

**SQLite:**
```lua
Config.Database = {
    type = 'sqlite',
    sqlitePath = 'resources/[core]/esv-core/database/esv.db'
}
```

### Framework-Einstellungen

In `resources/[core]/esv-core/shared/config.lua`:

```lua
Config.Framework = {
    identifier = 'license',  -- 'license', 'steam', 'discord', etc.
    locale = 'de',
    enableDebug = false
}
```

## 🔌 Dependencies

ESV benötigt folgende Dependencies:

- `ox_lib` - Utility-Bibliothek
- `oxmysql` - MySQL/MariaDB Treiber

Installiere diese über dein Resource-Management-System.

## 📝 Verwendung

### Player-Daten abrufen

```lua
local player = ESV.Player.Get(source)
```

### Geld hinzufügen

```lua
ESV.Player.AddAccountMoney(source, 'money', 1000)
```

### Item hinzufügen

```lua
ESV.Items.AddItem(source, 'bread', 5)
```

### Job setzen

```lua
ESV.Player.SetJob(source, 'police', 0)
```

## 🛠️ Entwicklung

### Neues Modul erstellen

1. Erstelle einen neuen Ordner in `resources/[scripts]/`
2. Erstelle `fxmanifest.lua` mit den notwendigen Dependencies
3. Implementiere Server- und Client-Skripte
4. Füge das Modul zur `server.cfg` hinzu

### UI-Komponenten

Das UI-Framework verwendet React. Komponenten befinden sich in:
```
resources/[core]/esv-ui/html/src/components/
```

## 🐛 Fehlerbehebung

### Datenbank-Verbindungsfehler

- Überprüfe die `mysql_connection_string` in `server.cfg`
- Stelle sicher, dass MariaDB/SQLite läuft
- Überprüfe Benutzerrechte

### Module laden nicht

- Überprüfe die `server.cfg` auf korrekte `ensure`-Reihenfolge
- Stelle sicher, dass alle Dependencies installiert sind
- Überprüfe die Konsolen-Ausgabe auf Fehler

## 📄 Lizenz

Dieses Projekt ist unter der MIT-Lizenz lizenziert.

## 👥 Mitwirkende

- ESV Development Team

## 🙏 Danksagungen

- FiveM Community
- ESX Framework (Inspiration)

## 📞 Support

Bei Fragen oder Problemen erstelle bitte ein Issue auf GitHub.

## 🔄 Changelog

### Version 1.0.0
- Initial Release
- 100+ Module implementiert
- Core-Framework vollständig
- React UI-Framework
- MariaDB & SQLite Support

---

**Made with ❤️ by the ESV Development Team**

