# Roadmap

> Deutsche Fassung. Englisches Original: [ROADMAP.md](ROADMAP.md)

Advanced ACME ist in der Beta. Diese Seite beschreibt den Weg zur ersten finalen Version und wie Versionen nummeriert werden.

## 0.2.0 – erste finale Version

**Ziel: Mitte Februar 2027**, sobald die Kriterien unten erfüllt sind.

### Kriterien

- [ ] **Funktionsstopp:** Bis 0.2.0 bringen reguläre Versionen nur Korrekturen und Updates des gebündelten acme.sh.
- [ ] **Erste automatische Erneuerungen bestätigt**, mit mehreren DNS-Anbietern und unter DSM 6.2.4. Zertifikate werden 30 Tage vor Ablauf erneuert, die meisten Installationen also Ende Januar oder Anfang Februar 2027 zum ersten Mal. Bitte meldet eure (DNS-Anbieter, DSM-Version) im [Forums-Thema](https://www.synology-forum.de/threads/advanced-acme-automatische-ssl-zertifikate-ionos-lets-encrypt-zerossl.142185/) oder als [GitHub-Issue](https://github.com/SoulInfernoDE/synology-advanced-acme/issues). Bisher bestätigt: Cloudflare, Hetzner.
- [ ] **Danach etwa zwei Wochen ohne neue Fehlermeldungen.**

### Inhalt

- [ ] **Zertifikate von einer anderen NAS**, bisher in den Testversionen 0.1.9x (Branch `peer-import`), mit Texten in allen 20 Sprachen.
- [ ] **Kein Beta-Kennzeichen** im Paket.
- [ ] Eine Versionsnummer über allen bisherigen Testversionen.

### Veröffentlichung

Zuerst als GitHub-Pre-Release. Nach etwa einer Woche ohne Fehlermeldungen wird sie zum neuesten Release, also zu der Version, die Paketquellen anbieten.

## Versionsnummern

| Art | Bis 0.2.0 | Ab 0.2.0 |
| --- | --- | --- |
| Reguläre Versionen | 0.1.x (derzeit 0.1.21) | 0.2.0 und höher |
| Testversionen neuer Funktionen | 0.1.9x | 0.1.9xx (bis 0.1.999) |

Bis 0.2.0 liegen Testversionen über den regulären Versionen, deshalb bieten Paketquellen, die jede neuere Version anbieten, auch die Testversionen an ([Issue #1](https://github.com/SoulInfernoDE/synology-advanced-acme/issues/1)). Ab 0.2.0 liegen Testversionen unter den regulären Versionen und werden nicht mehr als Update angeboten. Um eine Testversion auf 0.2.x auszuprobieren, Advanced ACME **ohne** „Daten löschen“ deinstallieren und die Testversion installieren; zurück auf dieselbe Weise. Einstellungen und Zertifikate bleiben erhalten.

## Nach 0.2.0

- Neue Funktionen kommen zuerst in Testversionen, dann in die nächste reguläre Version.
- Updates des gebündelten acme.sh kommen nach dem Testen als reguläre Versionen.
