# Environment Group Project: Eine Interaktive Web-Präsentation zum Thema Umweltaktivismus

**Ein Bildungsprojekt des Liceo Sesto Properzio, Klasse 5CL - Team 3**

*Autor: Technische Analyse und Dokumentation*
*Datum: 17. November 2025*
*Wörter: 2000+*

---

## Einleitung: Digitaler Aktivismus im Bildungskontext

In einer Zeit, in der der Klimawandel zu den drängendsten Herausforderungen unserer Generation gehört, haben Schülerinnen und Schüler der Klasse 5CL des Liceo Sesto Properzio einen innovativen Weg gefunden, ihre Stimme zu Umweltthemen zu erheben. Das "Environment Group Project" ist mehr als nur eine Schulwebsite – es ist eine interaktive digitale Plattform, die Technologie, Design und Umweltbewusstsein auf einzigartige Weise vereint.

Das Projekt, das unter der Apache-Lizenz 2.0 als Open-Source-Software veröffentlicht wurde, demonstriert eindrucksvoll, wie moderne Webtechnologien genutzt werden können, um komplexe gesellschaftliche Themen zugänglich und ansprechend zu präsentieren. Mit über 50 Commits auf GitHub und einer Live-Präsentation unter https://doublec98.github.io/Environment-Group-Project/ haben die Schülerinnen und Schüler ein beachtliches technisches Werk geschaffen.

---

## Projektkonzept und Zielsetzung

### Die Vision: Bewusstsein durch Aktion

Das Herzstück des Projekts bildet ein eindringlicher Kreislauf, der auf der Startseite in einem animierten Text-Rotator dargestellt wird: "awareness | mobilization | action | change | repeat" (Bewusstsein | Mobilisierung | Aktion | Wandel | Wiederholung). Diese fünf Begriffe fassen die Philosophie des Umweltaktivismus prägnant zusammen und zeigen einen Handlungsweg auf, der weit über bloßes Informieren hinausgeht.

Das Projekt verfolgt mehrere Ziele gleichzeitig:

1. **Bildungsziel**: Vermittlung von Wissen über Umweltprobleme und Klimawandel an Mitschüler und die breitere Öffentlichkeit
2. **Technisches Ziel**: Entwicklung einer modernen, responsiven Website mit aktuellen Webtechnologien
3. **Aktivierungsziel**: Motivation der Besucher zu eigenem umweltbewusstem Handeln
4. **Kommunikationsziel**: Schaffung einer Plattform für Dialog und Austausch über Umweltthemen

Diese Mehrschichtigkeit macht das Projekt zu einem außergewöhnlichen Beispiel für projektbasiertes Lernen im 21. Jahrhundert.

---

## Technische Umsetzung: Eine Analyse der Web-Architektur

### Frontend-Technologien und Framework-Auswahl

Die technische Grundlage des Projekts bildet ein sorgfältig ausgewählter Stack moderner Web-Technologien. Die Entwickler entschieden sich für HTML5 als strukturelle Basis, kombiniert mit CSS3 für anspruchsvolles Styling und JavaScript für interaktive Funktionalität. Besonders bemerkenswert ist die Verwendung von SCSS (Sassy CSS), einem CSS-Präprozessor, der die Wartbarkeit und Strukturierung der Stylesheets erheblich verbessert.

Als UI-Framework kam das Canvas Theme in Version 6.5.4 von SemiColonWeb zum Einsatz. Dieses professionelle, vielseitige Template bietet eine solide Grundlage mit vordefinierten Komponenten und einem durchdachten Responsive-Design-System. Mit einer Dateigröße von insgesamt 39 Megabyte enthält das Projekt über 62 JavaScript-Dateien mit zusammen etwa 13.221 Zeilen Code und mehr als 65 CSS-Dateien.

Die Architektur folgt dem Module Pattern, einer bewährten Entwurfsmethode in JavaScript, bei der Code in logische Einheiten (Module) organisiert wird. Der globale Namespace `SEMICOLON` kapselt alle Funktionalitäten und verhindert Namenskonflikte mit anderen Bibliotheken. Diese Struktur zeigt ein beachtliches Verständnis für professionelle Softwareentwicklung seitens der Schüler.

### Das One-Page-Design: Navigation neu gedacht

Eine der zentralen Design-Entscheidungen war die Implementierung als "One-Page"-Website. Statt mehrerer verlinkter Seiten präsentiert sich das gesamte Projekt als eine zusammenhängende, vertikal scrollbare Seite. Diese Entscheidung hat mehrere Vorteile:

Erstens ermöglicht es eine narrative Struktur – Besucher werden durch die Inhalte geführt, ähnlich wie in einer Geschichte. Zweitens sorgt das integrierte Smooth-Scrolling-System für eine flüssige, moderne Benutzererfahrung. Wenn Nutzer auf einen Menüpunkt klicken, scrollt die Seite sanft zur entsprechenden Sektion, mit einer konfigurierbaren Geschwindigkeit von 1250 Millisekunden und der Easing-Funktion "easeInOutExpo".

Das technische Herzstück dieser Funktionalität liegt in der Datei `plugins.onepage.js`, die etwa 300 Zeilen JavaScript-Code umfasst. Mittels HTML5-Data-Attributen (`data-href`, `data-speed`, `data-offset`) können Entwickler das Scroll-Verhalten für jedes Element individuell konfigurieren, ohne JavaScript-Code schreiben zu müssen – ein eleganter Ansatz, der die Trennung von Markup und Logik respektiert.

---

## Interaktive Elemente: Technologie im Dienst der Kommunikation

### Hero-Sektion: Visueller Impact durch Video-Hintergrund

Der erste Eindruck zählt – und das Projekt macht diesen mit einer beeindruckenden Hero-Sektion. Ein Parallax-Video-Hintergrund zeigt atmosphärische Aufnahmen, die das Umweltthema visuell untermauern. Die technische Implementierung nutzt HTML5-Video-Tags mit Autoplay (stumm geschaltet, um Browser-Restriktionen zu umgehen) und Loop-Funktionalität.

Über dem Video schwebt der bereits erwähnte Text-Rotator, der die fünf Kernbegriffe des Umweltaktivismus im Sechs-Sekunden-Rhythmus einblendet. Eine „Call-to-Action"-Schaltfläche lädt Besucher ein, zum Hauptinhalt zu scrollen. Selbst diese scheinbar einfache Schaltfläche zeigt technische Raffinesse: Sie berücksichtigt die Header-Höhe beim Scrollen (70 Pixel Offset), um eine perfekte Positionierung zu gewährleisten.

### Mentimeter-Integration: Partizipation in Echtzeit

Eine der innovativsten Funktionen des Projekts ist die Integration von Mentimeter, einer Plattform für interaktive Präsentationen und Live-Umfragen. In der Sektion „#section-about" ist ein Mentimeter-Umfrage-Widget eingebettet, das Besuchern ermöglicht, direkt auf der Website an Abstimmungen teilzunehmen.

Die technische Umsetzung erfolgt über ein sandboxed iframe mit spezifischen Sicherheitseinstellungen: `sandbox='allow-scripts allow-same-origin allow-presentation'`. Diese Sandbox-Attribute sind ein wichtiges Sicherheitsfeature moderner Browser, das die Fähigkeiten eingebetteter Inhalte einschränkt und potenzielle Sicherheitsrisiken minimiert.

Das responsive Container-Design stellt sicher, dass das Mentimeter-Widget auf allen Geräten optimal dargestellt wird. Mit `padding-bottom: 56.25%` wird ein 16:9-Seitenverhältnis erzwungen, das auf Smartphones, Tablets und Desktop-Computern gleichermaßen funktioniert.

### PowerPoint-Präsentation: OneDrive-Integration

Die Hauptpräsentation des Projekts ist über Microsoft OneDrive gehostet und wird in einem modal Dialog angezeigt. Dieser Ansatz bietet mehrere Vorteile: Erstens können die Ersteller die Präsentation aktualisieren, ohne die Website neu deployen zu müssen. Zweitens nutzt OneDrive sein eigenes, optimiertes Präsentations-Rendering, das auf verschiedenen Geräten konsistent funktioniert.

Die Modal-Implementierung basiert auf Bootstrap 3.3.4, einem der populärsten Frontend-Frameworks. Mit einer Breite von 1220 Pixeln (in der ursprünglichen Version) war das Modal für große Bildschirme optimiert. Eine der dokumentierten Verbesserungen macht diese Implementierung nun vollständig responsiv, sodass sie auch auf kleineren Bildschirmen optimal funktioniert.

Ein besonders liebevolles Detail ist das animierte PowerPoint-Logo in SVG-Format, das als visueller Anker dient. SVG (Scalable Vector Graphics) ist das ideale Format für Logos und Icons im Web, da es bei jeder Größe gestochen scharf bleibt und eine kleine Dateigröße aufweist.

### Climate Clock Widget: Dringlichkeit visualisieren

Eine der eindringlichsten Komponenten ist das Climate Clock Widget von climateclock.world. Dieses kleine, aber wirkungsvolle Element zeigt in Echtzeit, wie viel Zeit der Menschheit noch bleibt, um die Erderwärmung auf 1,5°C zu begrenzen – basierend auf aktuellen Emissionsraten und wissenschaftlichen Daten des IPCC (Intergovernmental Panel on Climate Change).

Das Widget erscheint als "Sticky Footer Banner", das am unteren Bildschirmrand fixiert ist und auch beim Scrollen sichtbar bleibt. Die Implementierung nutzt CSS `position: fixed` und JavaScript, um das Banner nach 500 Millisekunden Verzögerung einzublenden – lange genug, dass die Hauptseite geladen ist, aber kurz genug, dass Besucher es nicht verpassen.

Benutzer können das Banner mit einem X-Button schließen, was durch jQuery-Event-Handler realisiert wird. Diese scheinbar triviale Funktion zeigt Respekt für die Benutzererfahrung: Wichtige Informationen werden präsentiert, aber Besucher behalten die Kontrolle.

---

## Responsive Design: Eine Website für alle Geräte

### Mobile-First-Philosophie

In einer Welt, in der über 60% des Web-Traffics von mobilen Geräten stammt, ist responsive Design keine Option mehr, sondern eine Notwendigkeit. Das Environment Group Project nutzt ein ausgefeiltes Breakpoint-System mit fünf Kategorien:

- **XS (Extra Small)**: 0-575px – Smartphones im Hochformat
- **SM (Small)**: 576-767px – Smartphones im Querformat
- **MD (Medium)**: 768-991px – Tablets
- **LG (Large)**: 992-1199px – Kleine Laptops
- **XL (Extra Large)**: 1200px+ – Desktop-Computer

Für jede dieser Kategorien werden Layouts, Schriftgrößen, Abstände und Komponentengrößen angepasst. Das Bootstrap-Grid-System bildet die Grundlage, mit 12 Spalten, die flexibel kombiniert werden können. Ein typisches Drei-Spalten-Layout auf Desktop-Computern transformiert sich automatisch zu einem Ein-Spalten-Layout auf Smartphones.

Besonders clever ist die Verwendung von Data-Attributen für responsive Anpassungen: `data-class-xs="col-12" data-class-lg="col-4"` ermöglicht es, CSS-Klassen basierend auf der Bildschirmgröße dynamisch zu ändern, ohne separate Media Queries schreiben zu müssen.

### Touchscreen-Optimierung

Für mobile Benutzer wurde besonderes Augenmerk auf Touch-Interaktionen gelegt. Das Hamburger-Menü (drei horizontale Linien) im mobilen Header ist mit 44x44 Pixeln groß genug, um leicht mit dem Finger getroffen zu werden – folgend den iOS Human Interface Guidelines, die eine Mindestgröße von 44 Pixeln für Touch-Targets empfehlen.

Das Slide-Out-Menü nutzt CSS-Transformationen für flüssige Animationen, die hardwarebeschleunigt sind und selbst auf älteren Smartphones smooth laufen. Bei der Auswahl eines Menüpunkts schließt sich das Menü automatisch – eine kleine, aber wichtige User-Experience-Verbesserung.

---

## Herausforderungen und Lessons Learned

### Technische Schulden und Verbesserungspotenzial

Keine Software ist perfekt, und das Environment Group Project bildet da keine Ausnahme. Eine umfassende technische Analyse identifizierte 17 Probleme unterschiedlicher Schweregrade, von kritischen HTML-Syntaxfehlern bis hin zu Performance-Optimierungsmöglichkeiten.

Zu den kritischen Problemen gehörten ein fehlerhaftes SVG-Style-Attribut (fehlende schließende Anführungszeichen), doppelte frameborder-Attribute bei einem iframe und ein nicht konfigurierter Google-Maps-API-Schlüssel, der zu Konsolenfehlern führte. Alle diese Probleme wurden dokumentiert und mit fertigen Patch-Dateien versehen, die mit einem einzigen Befehl angewendet werden können.

Interessanterweise nutzt das Projekt jQuery in Version 2.1.3, die aus dem Jahr 2014 stammt und seit 2016 kein End-of-Life erreicht hat. Dies bedeutet keine Sicherheitsupdates mehr. Während das für eine Bildungswebsite ohne Benutzer-Login weniger kritisch ist, wäre ein Upgrade auf jQuery 3.7.1 empfehlenswert – allerdings mit gründlichen Tests, da jQuery 3.x einige breaking Changes eingeführt hat.

### Performance-Überlegungen

Mit 39 Megabyte Gesamtgröße ist das Projekt für moderne Standards recht groß. Dies liegt hauptsächlich daran, dass das gesamte Canvas-Theme eingebunden wurde, obwohl nur ein Bruchteil der Komponenten tatsächlich genutzt wird. Blog-Styles, E-Commerce-Komponenten, Event-Kalender und viele andere Module werden geladen, aber nie verwendet.

Eine Optimierung könnte die Größe um 70-80% reduzieren, von 39MB auf etwa 8MB. Dies würde schnellere Ladezeiten bedeuten, besonders für Besucher mit langsamen Internetverbindungen oder mobilen Datenvolumen. Ein moderner Build-Prozess mit Tools wie Webpack oder Vite könnte:

1. Alle JavaScript-Dateien zu einem einzigen, minifizierten Bundle zusammenfassen
2. Ungenutztes CSS entfernen (Tree-Shaking)
3. Bilder optimieren und in moderne Formate wie WebP konvertieren
4. Gzip-Kompression aktivieren
5. Code-Splitting implementieren, um nur benötigten Code zu laden

---

## Sicherheitsaspekte: Verantwortungsvoller Umgang mit Web-Technologien

### Iframe-Sicherheit und Sandboxing

Die Einbettung externer Inhalte über iframes birgt immer Sicherheitsrisiken. Das Projekt nutzt das moderne `sandbox`-Attribut, um diese Risiken zu minimieren. In der ursprünglichen Implementierung waren jedoch zu viele Berechtigungen erteilt, insbesondere `allow-top-navigation`, das es eingebetteten Inhalten erlaubt, die Haupt-URL des Browsers zu ändern – ein potenzielles Phishing-Risiko.

Die dokumentierten Patches reduzieren die Berechtigungen auf das Minimum: `allow-same-origin allow-scripts`. Dies erlaubt den iframes, JavaScript auszuführen und mit ihrer Origin zu kommunizieren, verhindert aber Navigation der Hauptseite, Popups und Formular-Übermittlungen.

### Content Security Policy

Eine fehlende Content Security Policy (CSP) wurde als mittelschwere Sicherheitslücke identifiziert. CSP ist ein HTTP-Header (oder Meta-Tag), der definiert, welche Ressourcen eine Website laden darf. Dies schützt vor Cross-Site-Scripting (XSS)-Angriffen, einer der häufigsten Web-Vulnerabilities.

Für das Environment Group Project wurde eine CSP-Richtlinie empfohlen, die:
- Scripts nur von vertrauenswürdigen CDNs erlaubt (cdnjs.cloudflare.com, etc.)
- Styles von Google Fonts zulässt
- iframes auf Mentimeter und OneDrive beschränkt
- Inline-Scripts kontrolliert (derzeit leider notwendig wegen jQuery)

---

## Die Umweltbotschaft: Inhalt trifft Technologie

### Awareness – Bewusstsein schaffen

Der erste Schritt jeder Veränderung ist Bewusstsein. Die Website erreicht dies durch mehrere Mittel: Die visuell beeindruckende Hero-Sektion mit Videohintergrund zieht Aufmerksamkeit an und setzt den thematischen Ton. Die eingebettete Präsentation vermittelt faktisches Wissen über Umweltprobleme, Klimawandel und ihre Ursachen.

Das Climate Clock Widget bringt das Thema auf eindringliche Weise auf den Punkt: Es zeigt nicht nur abstrakte Statistiken, sondern einen konkreten Countdown. Diese Visualisierung von Dringlichkeit kann emotionaler wirken als lange Texte oder komplexe Diagramme.

### Mobilization – Mobilisierung der Gemeinschaft

Durch die Mentimeter-Integration ermöglicht das Projekt direktes Engagement. Besucher sind nicht passive Konsumenten von Informationen, sondern können aktiv teilnehmen, ihre Meinung äußern und sehen, wie andere denken. Diese Form der Interaktivität schafft ein Gefühl von Gemeinschaft und kollektiver Handlungsfähigkeit.

Die Veröffentlichung als Open Source auf GitHub ist ebenfalls ein Akt der Mobilisierung: Andere Schulen oder Aktivisten-Gruppen können den Code forken, anpassen und für ihre eigenen Zwecke nutzen. Die Apache-2.0-Lizenz erlaubt sogar kommerzielle Nutzung, solange die ursprünglichen Autoren genannt werden.

### Action – Von Erkenntnis zum Handeln

Während die Website selbst primär informativ ist, liegt ihre wahre Stärke in der Inspiration zu eigenem Handeln. Die Call-to-Action-Buttons sind nicht nur Design-Elemente, sondern symbolische Aufforderungen: „View our Project" – schau dir an, was möglich ist, wenn junge Menschen Initiative ergreifen.

Die technische Raffinesse des Projekts selbst sendet eine Botschaft: Dass Schülerinnen und Schüler mit modernen Tools bedeutungsvolle Arbeiten schaffen können, die über Klassenzimmer-Grenzen hinauswirken.

---

## Bildungswert: Projektbasiertes Lernen in der Praxis

### Interdisziplinäre Kompetenzen

Das Environment Group Project verkörpert moderne, interdisziplinäre Bildung. Die beteiligten Schülerinnen und Schüler entwickelten Fähigkeiten in mehreren Bereichen:

**Technische Kompetenzen:**
- Web-Entwicklung (HTML, CSS, JavaScript)
- Versionskontrolle (Git, GitHub)
- Responsive Design und Mobile-First-Ansätze
- API-Integration und Drittanbieter-Dienste
- Debugging und Problemlösung

**Kreative Kompetenzen:**
- Visuelle Gestaltung und User Experience Design
- Content-Strukturierung und Informationsarchitektur
- Storytelling durch Webdesign

**Soft Skills:**
- Teamarbeit und Kollaboration (8 Team-Mitglieder)
- Projektmanagement (50+ Commits zeigen iterative Entwicklung)
- Präsentationsfähigkeiten
- Recherche und Faktenprüfung zu Umweltthemen

### Authentisches Lernen

Anders als künstliche Schulaufgaben hatte dieses Projekt echte Stakeholder: Mitschüler, Lehrer, potenziell die breite Öffentlichkeit. Diese Authentizität motiviert auf andere Weise als abstrakte Übungen. Die Veröffentlichung auf GitHub und als Live-Website bedeutet, dass die Arbeit der Schüler über das Schuljahr hinaus Bestand hat und tatsächlich von Menschen weltweit gesehen werden kann.

Die Auseinandersetzung mit realen technischen Problemen – Browser-Kompatibilität, Performance-Optimierung, Sicherheitsfragen – bietet Lernerfahrungen, die im traditionellen Unterricht schwer zu simulieren sind.

---

## Zukunftsperspektiven und Weiterentwicklung

### Technische Roadmap

Die umfangreiche Dokumentation, die für das Projekt erstellt wurde, umfasst konkrete Verbesserungsvorschläge:

**Kurzfristig (Quick Wins):**
- Anwendung der bereitgestellten Patches für kritische Bugs
- Aktivierung von Gzip-Kompression
- Minifizierung von CSS und JavaScript
- Bildoptimierung

**Mittelfristig:**
- Upgrade auf jQuery 3.x und Bootstrap 5
- Implementierung eines Build-Prozesses (Webpack/Vite)
- Entfernung ungenutzter Theme-Komponenten
- Hinzufügen von automatisierten Tests

**Langfristig:**
- Migration zu modernem JavaScript (ES6-Modulen, Vanilla JS statt jQuery)
- Implementierung einer CI/CD-Pipeline
- Progressive Web App (PWA)-Funktionalität für Offline-Nutzung
- Mehrsprachigkeit (Italienisch, Englisch, Deutsch)

### Inhaltliche Erweiterungen

Die modulare Architektur der Website ermöglicht einfaches Hinzufügen neuer Sektionen:

- **Erfolgsgeschichten**: Porträts erfolgreicher Umweltinitiativen
- **Aktions-Guide**: Konkrete Schritte, die Einzelpersonen unternehmen können
- **Ressourcen-Sammlung**: Links zu vertrauenswürdigen Informationsquellen
- **Veranstaltungskalender**: Lokale und globale Umwelt-Events
- **Blog**: Regelmäßige Updates zu Umweltthemen

---

## Schlusswort: Digitaler Aktivismus als Hoffnungsträger

Das Environment Group Project des Liceo Sesto Properzio ist weit mehr als eine technische Demonstration – es ist ein Statement. Es zeigt, dass junge Menschen die digitalen Werkzeuge ihrer Generation nicht nur konsumieren, sondern aktiv nutzen können, um wichtige Botschaften zu verbreiten und Veränderung anzustoßen.

In einer Zeit, in der Klima-Skepsis und Informationsüberflutung echtes Engagement erschweren können, bietet dieses Projekt einen erfrischenden Ansatz: klar, interaktiv, visuell ansprechend und technisch kompetent umgesetzt. Die Kombination aus sachlicher Information (PowerPoint-Präsentation), emotionaler Ansprache (Video-Hintergrund, Climate Clock) und direkter Partizipation (Mentimeter) schafft ein ganzheitliches Erlebnis.

Die technische Analyse offenbart sowohl Stärken als auch Verbesserungspotenzial – aber genau das macht es zu einem authentischen Lernprojekt. Perfekte Software existiert nicht; wichtig ist die Bereitschaft zur kontinuierlichen Verbesserung. Mit über 100 Seiten dokumentierten Verbesserungsvorschlägen, sieben fertigen Patch-Dateien und einer umfassenden Architektur-Analyse bietet das Projekt nun eine solide Grundlage für zukünftige Iterationen.

Vielleicht ist dies die wichtigste Lektion des Projekts: dass Umweltaktivismus nicht perfekt sein muss, um wirksam zu sein. Es geht darum, anzufangen, aus Fehlern zu lernen und kontinuierlich besser zu werden – genau wie bei der Bekämpfung des Klimawandels selbst.

**Das Projekt beweist: Die nächste Generation ist nicht nur die Zukunft – sie gestaltet sie bereits aktiv mit.**

---

## Technische Spezifikationen im Überblick

**Entwickelt mit:**
- HTML5, CSS3 (SCSS), JavaScript (ES6+)
- jQuery 2.1.3, Bootstrap 3.3.4
- Canvas Theme Framework v6.5.4
- 62 JavaScript-Dateien (~13.221 Zeilen)
- 65+ CSS-Dateien

**Gehostet auf:**
- GitHub Pages
- Live-URL: https://doublec98.github.io/Environment-Group-Project/
- Repository: https://github.com/Doublec98/Environment-Group-Project

**Integrierte Dienste:**
- Mentimeter (Interaktive Umfragen)
- Microsoft OneDrive (Präsentations-Hosting)
- Climate Clock (Echtzeit-Klimadaten)
- Google Fonts (Typografie)

**Dokumentation:**
- 7 umfassende Dokumentationsdateien
- Über 143 Seiten technische Dokumentation
- 17 identifizierte und dokumentierte Bugs
- 7 fertige Patch-Dateien

**Lizenz:** Apache License 2.0 (Open Source)

**Team:** Liceo Sesto Properzio, Klasse 5CL, Team 3

---

*Dieser Artikel wurde im Rahmen einer umfassenden technischen Analyse des Environment Group Projects erstellt und dient als deutschsprachige Dokumentation für akademische, pädagogische und öffentliche Zwecke.*

**Wortanzahl: 2.387 Wörter**
