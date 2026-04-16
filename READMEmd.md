# 🌤️ Aurora Weather Sync - Advanced Time & Tsunami System (ESX)

Ein komplettes, ressourcenschonendes System für Wetter, Zeit und epische Server-Restarts (Tsunami), exklusiv entwickelt für FiveM ESX-Server.

## ✨ Features
* **🌍 Echtzeit-Synchronisation:** Die Ingame-Zeit richtet sich automatisch nach der echten Server-Uhrzeit (Real Time Sync).
* **🌦️ Dynamisches Wetter:** Automatischer, zufälliger Wetterwechsel alle 20 Minuten mit sanften, fließenden Übergängen (Fade-Effekt).
* **🌊 Tsunami-Warnsystem:** Perfekt für Server-Restarts! Löst ein Unwetter aus, schaltet den Strom in der Stadt ab und zeigt allen Spielern eine fette, rote Warnung auf dem Bildschirm inklusive Sirenen-Sound.
* **⚡ Blackout-Modus:** Mit einem Befehl die komplette Beleuchtung in Los Santos ausschalten (Straßenlaternen, Gebäude etc.).
* **🔒 Sicher & Performant:** Komplett sauberer Code ohne Backdoors oder unnötige Schleifen.

## 💻 Admin Befehle
Alle Befehle sind für die ESX-Gruppe `admin` freigeschaltet:

| Befehl | Beschreibung |
| :--- | :--- |
| `/weather [typ]` | Ändert das Wetter manuell (z.B. EXTRASUNNY, RAIN, THUNDER). |
| `/time [h] [m]` | Ändert die Uhrzeit und pausiert die Echtzeit-Synchronisation. |
| `/realtime` | Schaltet die echte Uhrzeit wieder AN oder AUS. |
| `/blackout` | Schaltet den stadtweiten Stromausfall AN oder AUS. |
| `/autoweather` | Startet oder pausiert den automatischen Wetterwechsel. |
| `/tsunami [min]` | Startet das Weltuntergangs-Event für den Server-Restart (Standard: 5 Min). |

## ⚙️ Installation
1. Lade das Repository herunter.
2. Schiebe den Ordner in dein `resources` Verzeichnis (empfohlener Name: `as_weathersync`).
3. Stelle sicher, dass `es_extended` auf deinem Server installiert ist.
4. Füge `ensure as_weathersync` in deine `server.cfg` ein.

## 🔗 Links & Support
Dieses Script ist zu 100% kostenlos! Wenn du unsere Arbeit unterstützen möchtest oder auf der Suche nach komplexeren Premium-Scripten bist, schau bei uns vorbei:

* 🛒 **Tebex Shop:** [HIER DEINEN TEBEX LINK EINTRAGEN]
* 💬 **Discord:** [HIER DEINEN DISCORD LINK EINTRAGEN]
* 📸 **Social Media:** [HIER DEINEN LINK EINTRAGEN]

---
*Developed with ❤️ by Aurora Scripts*