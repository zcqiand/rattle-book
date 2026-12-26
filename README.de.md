# Rattle von den Grundlagen bis zur Projektpraxis – Codelistings

[English](README.md) | [日本語](README.ja.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | Deutsch | [Español](README.es.md)

## Über dieses Buch

Rattle ist eine am 2026-12-17 von Anthropic als Open Source veröffentlichte, verifikationsorientierte Systemprogrammiersprache: Rust-Stil, mit abhängigen Typen, bei der ein Programm zusammen mit seinem Code mathematische Beweise ausliefern muss, um den Build zu bestehen – Code ohne Beweise gelangt nicht einmal zur Kompilierung. Damit verlagert Rattle formale Verifikation von „nachträglicher Stichprobe“ auf „Vollständigkeit zur Kompilierzeit“, bringt aber auch Hürden mit sich: Wie schreibt man Beweise, wie liest man Verifikationsfehler, lohnt sich der Aufwand für diese Toolchain? Außerhalb der offiziellen Dokumentation hat das kaum jemand systematisch erklärt.

Dieses Buch richtet sich an Ingenieure und Studierende mit Rust- oder vergleichbaren Systemsprachen-Kenntnissen, die formale Verifikation an einer realen Toolchain selbst erleben möchten: vom Empfang des ersten Verifikationsnachweises über das Schreiben von Verträgen und die Fehlerdiagnose bis zur Reproduktion der offiziellen Verifikationsbeispiele – durchgängig auf der realen Bazel-Toolchain.

Nach der Lektüre nehmen Sie nicht nur Syntax mit: Band 5 beantwortet mit den am Tag nach der Veröffentlichung offengelegten 3 Parser-Bugs die Frage „Was genau haben Sie da eigentlich bewiesen?“ und liefert eine dreistufige Entscheidungscheckliste (bleiben oder gehen) sowie eine Tabelle mit Verifikationsdenk-Assets, die sich auf verwandte Systeme wie Lean und SPARK übertragen lässt – selbst wenn Sie Rattle künftig nicht mehr einsetzen, bleibt dieses Framework nutzbar.

## Merkmale dieses Buchs

- **Rolle des Begleit-Repositoriums**: Alle Codelistings des Buchs sind kapitelweise im Begleit-Repositorium zcqiand/rattle-book gesammelt und entsprechen 1:1 den (Listing N-M)-Überschriftenblöcken im Fließtext – zum Nachschlagen.
- **Deliverables pro Kapitel**: Jedes Kapitel ist an ausführbare Deliverables gebunden – Befehlskarten, Vergleichstabellen, Diagnose-Checklisten, Retrospektiv-Frameworks. Sie nehmen wiederverwendbare Dateien mit nach Hause, kein „grob verstanden“.
- **Disziplin bei Messwerten**: Offizielle Angaben und Messungen des Autors werden getrennt dargestellt; Befehle und Zahlen, die nicht auf dem Rechner des Autors liefen, sind überall ehrlich mit „lokal nicht reproduziert“ gekennzeichnet und werden nicht als Messung ausgegeben.
- **Drei Reproduktionsfälle**: Band 4 reproduziert die drei offiziellen Rattle-Beispiele „vertragsgetrieben“ – zlib (Skelettkapitel), ray_tracer und exprc (vom Skelett bis zur bestandenen Verifikation, plus Nachprüfung mit absichtlich injizierten Bugs) – dazu ein Kapitel zur Vertragsabdeckungs-Analyse von bob v1.1.1.
- **Ehrliche Haltung zur Offenlegung eines Waisenprojekts**: Rattle ist eine Research Preview; Upstream wird nicht gepflegt, nimmt keine Beiträge an und hat null Releases. Das Buch legt diesen Zustand ehrlich dar und tauscht „vielleicht der einzige eigenständige Nachweis einer eingestellten Sprache“ gegen eine klarsichtige Leserschaft.
- **Dreischichtige Zuordnung echter Bugs**: Auf Basis der 3 Parser-Bugs in der am Tag nach der Veröffentlichung öffentlich gemachten Community-Issue #53 wird jeder Fall im Dreischicht-Framework „Spezifikation / Beweis / Modell“ nachvollzogen.

## Fall-Repositories

Das Begleit-Repositorium des Buchs ist das Code-Auszugs-Repositorium zcqiand/rattle-book; der Reproduktionscode liegt kapitelweise in Unterverzeichnissen des Begleit-Repositoriums, die offiziellen Original-Repositorien sind in der Tabelle unten verlinkt und ohne jede Änderung übernommen.

| Repository | Beschreibung |
| :--------- | :------------- |
| zcqiand/rattle-book | Begleit-Repositorium des Buchs: Kapitel-Codelistings in kapitelweisen Verzeichnissen, inklusive Reproduktionscode und Errata |
| anthropics/rattle | Offizielles rattle-Repository (Research Preview): Compiler, antt, x86-model und die drei Beispiele zlib/ray_tracer/exprc |
| Bndrwe/bob | Offizielles bob-Repository: Gegenstand der Analyse in diesem Buch ist Tag v1.1.1 (MIT-Lizenz) |

## Zu den Codelistings

Alle Codelistings des Buchs sind in diesem Verzeichnis gesammelt und entsprechen den (Listing N-M)-Überschriftenblöcken im Manuskript.

### Laufzeitumgebung

```bash
Code und Befehle des Buchs wurden mit den folgenden eingefrorenen Versionen gemessen (Windows-/macOS-Leser beachten die ehrlichen Hinweise unten):

| Komponente | Version |
|------|------|
| rattle | commit-3237c14 (Erstveröffentlichung 2026-12-17, einziger Commit im Repository) |
| bob | 1.1.1 |
| bazel | 9.3.1 (offizieller .bazelversion-Pin von rattle) |
| rules_rust | 0.74.0 |
| rust_toolchain | nightly-2026-08-15 |

- Umfang der Messung: gemessen auf einem Linux-x86-64-Host (AVX2-Befehlssatz erforderlich). Die offizielle Bootstrap-Schwelle liegt bei 12 Kernen / 32 GiB RAM (16 GiB für Verifikationsläufe); der Autor hat Quellplatzierung und Umgebungsprüfung auf einem Cloud-Host mit 2 Kernen und 1,9 GiB abgeschlossen. Vollständiger Bootstrap und Verifikationsläufe wurden auf dem Rechner des Autors nicht reproduziert; alle betroffenen Stellen im Text sind gekennzeichnet.
- Windows-Leser: über WSL in die Linux-Umgebung wechseln und denselben Weg gehen (Angabe der offiziellen Dokumentation, vom Autor nicht gemessen); macOS nicht gemessen.
- Das Buch verwendet durchgehend kein Docker/keine Container; der rattle-Compiler hat keine vorkompilierte Distribution, der einzige Bezugsweg ist der Bootstrap aus dem Quellcode (Angabe der offiziellen README). Bazel-Builds benötigen Netzwerk; Offline-Umgebungen müssen ein Abhängigkeitsverzeichnis (distdir) vorab bereitstellen.
```

### Verzeichnisstruktur

```
src/
├── 代码清单2-* … 代码清单24-*   # Kapitel 2–24, insgesamt 99 Listing-Dateien (Namensschema „代码清单N-M_ 描述.扩展名“)
└── extracted_code_manifest.json   # Index aller Listings (title/lang/chapter_file/line/extracted_file/source)
```

## Weitere Ressourcen

- Begleit-Repository: https://github.com/zcqiand/rattle-book
- Errata und Problemfeedback: https://github.com/zcqiand/rattle-book/issues
- E-Mail: 1282301776@qq.com
