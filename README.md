# The Fretboard Cycle · Quintenzirkel & CAGED Blueprint

Interaktive Gitarren-Theorie-App (100 % offline-fähig, inkl. eingebetteter Studio-Gitarrensamples) für **iPhone, iPad & Desktop**.

## Features
- **The Fretboard Cycle (12-Bund-Kreis):** Rotierendes 12-Bund-Griffbrett mit allen 5 **CAGED-Shapes** (`C–A–G–E–D`), Sattel-Markierung (`open = 12`, `1 = 13`) und `CAGED` / `Alle 72`-Ansicht.
- **Interaktiver Quintenzirkel & 12-Ton-Uhr:** Dur außen (`IV–I–V–vii°`), paralleles Moll innen (`ii–vi–iii`), rotierender diatonischer Bogen, Stufenanzeige & Vorzeichen.
- **The CAGED Blueprint:** Lineares Griffbrett (`open–13`) synchronisiert mit dem Kreis oben.
- **Harmonie & Skalen:** Dur, Pentatonik, alle **7 Kirchentonarten (Moden)** (Parallel & Relativ inkl. Charakterton), **Triads (3-st.)** und **Jazz-Vierklänge (4-st.)**.
- **Typische Kadenzen:** Blues (`12-Bar Blues`, `Moll-Blues`, `Jazz-Blues`), Rock (`Classic Rock I–♭VII–IV–I`, `Blues-Rock`, `Epic Rock`, `Andalusisch`, `50s Rock`), Pop/Funk (`Pop`, `Ballade`, `Funk/Dorian`, `Neo-Soul`) und Jazz (`ii–V–I`, `Turnaround`, `Quintfall`) – inklusive leiterfremder Akkorde.
- **Studio-Gitarrensound (100 % Offline):** E-Gitarre (warmer Neck-Pickup & 3D-Raum) und Akustikgitarre (Steel-String Fingerstyle).

---

## Option 1: Sofort auf dem iPhone installieren (ohne Mac, 100 % Offline-PWA)
1. Öffne **`https://laluz742.github.io/guitar/`** in **Safari** auf deinem iPhone oder iPad.
2. Tippe unten auf **Teilen** (`□↑`) → **Zum Home-Bildschirm**.
3. Die App erscheint mit eigenem Obsidian-Gold-Icon auf deinem Home-Bildschirm, startet im Vollbildmodus und funktioniert dank Service Worker (`sw.js`) komplett **offline**.

## Option 2: Als native iOS-App über Xcode installieren (`ios/`)
1. Repository auf dem Mac klonen und `ios/FretboardCycle.xcodeproj` in **Xcode 15/16** öffnen.
2. Unter **Signing & Capabilities** dein Apple-ID-Team auswählen (kostenlose Apple-ID genügt für das eigene iPhone; bei Bedarf Bundle Identifier anpassen).
3. iPhone per USB verbinden (oder Simulator wählen) und **Run (`⌘R`)** drücken.

Die native App konfiguriert `AVAudioSession` automatisch auf `.playback` (Gitarrensound funktioniert auch bei stummgeschaltetem iPhone-Schalter) und bietet natives Haptic Feedback beim Antippen von Noten und Akkorden.
