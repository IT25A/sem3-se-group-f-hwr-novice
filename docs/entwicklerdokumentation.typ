// ============================================================================
// HWR Novice – Entwicklerdokumentation
// Kompakte, druckfertige Typst-Datei ohne externe Assets.
// ============================================================================

#set document(
  title: "HWR Novice – Entwicklerdokumentation",
  author: "Team Gruppe F (HWR Berlin)",
  date: datetime(year: 2026, month: 11, day: 29),
)

// Farben & Typografie
#let primary-color = rgb("#0f4c5c")
#let accent-color = rgb("#2b6cb0")
#let muted-color = rgb("#555b6e")
#let light-bg = rgb("#f4f7f9")
#let border-color = rgb("#cbd5e1")

#set text(
  font: ("Helvetica Neue", "Arial"),
  size: 10pt,
  lang: "de",
  fill: rgb("#1e293b"),
)

#set par(
  justify: true,
  leading: 0.62em,
  spacing: 0.8em,
)

#set page(
  paper: "a4",
  margin: (top: 2.3cm, bottom: 2.3cm, left: 2.2cm, right: 2.2cm),
  header: context {
    if counter(page).get().first() > 1 {
      set text(size: 8.5pt, fill: muted-color)
      grid(
        columns: (1fr, 1fr),
        align(left)[HWR Novice – Entwicklerdokumentation],
        align(right)[Software-Engineering (Gruppe F)],
      )
      v(-0.4em)
      line(length: 100%, stroke: 0.4pt + border-color)
    }
  },
  footer: context {
    if counter(page).get().first() > 1 {
      line(length: 100%, stroke: 0.4pt + border-color)
      v(-0.4em)
      set text(size: 8.5pt, fill: muted-color)
      grid(
        columns: (1fr, 1fr),
        align(left)[Stand: 29. November 2026],
        align(right)[Seite #counter(page).display("1 von 1", both: true)],
      )
    }
  },
)

// Überschriften
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(0.4em)
  set text(size: 15.5pt, weight: "bold", fill: primary-color)
  block(below: 0.8em)[
    #it
    #v(-0.35em)
    #line(length: 100%, stroke: 1.2pt + primary-color)
  ]
}

#show heading.where(level: 2): it => {
  v(0.8em)
  set text(size: 12pt, weight: "bold", fill: rgb("#1e3a5f"))
  block(below: 0.45em, sticky: true, it)
}

// Code-Formatierung
#show raw.where(block: false): it => box(
  fill: light-bg,
  inset: (x: 3pt, y: 1pt),
  outset: (y: 1pt),
  radius: 2pt,
  text(font: ("Menlo", "DejaVu Sans Mono"), size: 8.6pt, it),
)

#show raw.where(block: true): it => block(
  width: 100%,
  fill: light-bg,
  stroke: (left: 2.5pt + primary-color, rest: 0.5pt + border-color),
  inset: 8pt,
  radius: 3pt,
  breakable: true,
  text(font: ("Menlo", "DejaVu Sans Mono"), size: 8.4pt, it),
)

// Tabellen-Styling
#set table(
  stroke: 0.5pt + border-color,
  inset: (x: 7pt, y: 5pt),
  fill: (_, y) => if y == 0 { primary-color } else if calc.odd(y) { white } else { light-bg },
)

#show table.cell.where(y: 0): set text(fill: white, weight: "bold", size: 8.8pt)
#show table.cell: set text(size: 8.8pt)

// Hilfsfunktionen
#let layer-box(titel, untertitel, inhalt) = rect(
  width: 100%,
  inset: 8pt,
  radius: 3pt,
  fill: light-bg,
  stroke: (left: 3pt + primary-color, rest: 0.5pt + border-color),
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 8pt,
    text(weight: "bold", fill: primary-color, size: 9.2pt)[#titel],
    align(right, text(size: 8.2pt, fill: muted-color)[#untertitel]),
  )
  #v(0.15em)
  #text(size: 8.8pt)[#inhalt]
]

#let adr-card(id, titel, status, kontext, entscheidung, alternativen, konsequenzen) = {
  block(breakable: false, below: 0.9em)[
    #table(
      columns: (22%, 78%),
      fill: (x, y) => if y == 0 { primary-color } else if x == 0 { light-bg } else { white },
      table.cell(colspan: 2)[
        #grid(
          columns: (1fr, auto),
          text(fill: white, weight: "bold", size: 9.5pt)[#id: #titel],
          text(fill: white, size: 8.5pt)[Status: #status],
        )
      ],
      [*Kontext*], [#kontext],
      [*Entscheidung & Warum*], [#entscheidung],
      [*Alternativen*], [#alternativen],
      [*Konsequenzen*], [#konsequenzen],
    )
  ]
}

// ============================================================================
// DECKBLATT
// ============================================================================

#page(margin: (top: 3cm, bottom: 2.5cm, left: 2.5cm, right: 2.5cm), header: none, footer: none)[
  #v(1.5cm)
  #text(size: 10.5pt, weight: "bold", fill: accent-color, tracking: 1.5pt)[TECHNISCHE SYSTEMDOKUMENTATION]
  #v(0.5cm)
  #text(size: 30pt, weight: "bold", fill: primary-color)[HWR Novice]
  #v(0.2cm)
  #text(size: 16pt, fill: muted-color)[Entwicklerdokumentation]
  #v(0.7cm)
  #line(length: 100%, stroke: 2pt + primary-color)
  #v(0.7cm)

  #text(size: 10.5pt)[
    Studienbegleiter für Studierende der HWR Berlin: Stundenplan, Termine, Modulfortschritt, Pomodoro-Timer und iCal-Export in einer Webanwendung.
  ]

  #v(2.5cm)

  #grid(
    columns: (28%, 72%),
    row-gutter: 10pt,
    [*Version*], [`0.0.1`],
    [*Datum*], [29. November 2026],
    [*Kontext*], [Modul Software-Engineering, Gruppe F (HWR Berlin)],
    [*Team*], [Melvin Focke, Finn Margraf, Oleksii Khmara, Marc-Michel Münch],
  )
]

// ============================================================================
// INHALTSVERZEICHNIS
// ============================================================================

#outline(
  title: [Inhaltsverzeichnis],
  depth: 2,
  indent: 1.4em,
)

// ============================================================================
// KAPITEL 1: SYSTEM- & ARCHITEKTURÜBERSICHT
// ============================================================================

= System- & Architekturübersicht

== Ziel und Überblick

*HWR Novice* bietet Studierenden der HWR Berlin eine übersichtlichere und besser integrierte Alternative zu den bestehenden Hochschulangeboten. Die Anwendung ist ein *Full-Stack-Monolith* auf Basis von SvelteKit 3 (Svelte 5) und TypeScript mit eingebetteter SQLite-Datenbank in einem einzelnen Node.js-Prozess.

Funktionsumfang: Authentifizierung (inkl. optionaler AStA-Rolle), Dashboard (Agenda, ECTS, Klausuren, Fokuszeit, Semesterverlauf), Kalender mit HWR-Stundenplan und iCal-Export, Modulverwaltung sowie Pomodoro-Lern-Timer. Zugunsten einer stabilen und termingerechten Kernplattform wurde der Umfang bewusst fokussiert (u. a. Verzicht auf eine ursprünglich angedachte LLM-Integration; siehe ADR-005). Die Umsetzung erfolgte im Team anhand klarer, kompetenzorientierter Zuständigkeiten (UI/Styling, Backend/Auth/Kalender, AStA-Events sowie Architektur/Sync/Dashboard/DevOps).

== Schichtenarchitektur

Das System ist in vier klar getrennte Schichten aufgebaut:

#v(0.3em)
#layer-box(
  "1. Präsentationsschicht (Client & SSR)",
  "src/routes/, src/lib/components/, src/lib/pomodoro.svelte.ts",
  [Svelte-5-Komponenten (Runes-Modus), Route-Group-Layouts sowie clientseitiger Timer-State (`localStorage`) und Formular-Ladezustände (`Pending`).],
)
#align(center, text(size: 9pt, fill: muted-color)[↓ HTTP / Form Actions / JSON ↓])
#layer-box(
  "2. Request-Orchestrierung & Zugriffsschutz",
  "src/hooks.server.ts, +page.server.ts, +layout.server.ts, +server.ts",
  [Zentrale Session-Prüfung für alle Routen unter `/(auth)`, serverseitiges Laden (`load`), Mutationen über Form Actions sowie Endpunkte (`/health`, `/ical/[token].ics`, `/pomodoro/session`, `/calendar`).],
)
#align(center, text(size: 9pt, fill: muted-color)[↓ Funktionsaufrufe ↓])
#layer-box(
  "3. Domänen- & Integrationslogik",
  "src/lib/server/{auth,calendar,courses,dashboard,hwrical,ical,lessons,modules}",
  [Fachlogik für Auth, Kalender-Aggregation, Fortschrittsberechnung, Dashboard-Metriken, RFC-5545-iCal-Export und Stundenplan-Sync.],
)
#align(center, text(size: 9pt, fill: muted-color)[↓ Drizzle ORM / HTTP Fetch ↓])
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  layer-box(
    "4a. Persistenz (SQLite)",
    "src/lib/server/db/, drizzle/",
    [`better-sqlite3` im WAL-Modus mit 9 Tabellen und versionierten SQL-Migrationen (persistentes Docker-Volume).],
  ),
  layer-box(
    "4b. Externe Schnittstellen",
    "HWR-iCal-Dienst & Kalender-Apps",
    [Abruf von Kursliste und Stundenplan-Feeds; Ausgabe eines persönlichen `.ics`-Feeds per geheimem Token.],
  ),
)
#v(0.3em)

== Technologie-Stack

#table(
  columns: (23%, 27%, 15%, 35%),
  [Kategorie], [Technologie], [Version], [Zweck],
  [Runtime], [Node.js], [`26-slim` (Docker), `>= 22.18` lokal], [Server-Runtime & Type-Stripping in Scripts],
  [Framework], [`@sveltejs/kit` / `svelte`], [`^3.0.0` / `^5.57.1`], [Full-Stack-Routing, SSR, Form Actions, Runes-UI],
  [Adapter & Build], [`@sveltejs/adapter-node`, `vite`], [`^6.0.1`, `^8.3.0`], [Node-HTTP-Server-Build & Dev-Server],
  [Sprache], [`typescript`], [`^6.0.3`], [Statische Typisierung (`strict: true`)],
  [Datenbank & ORM], [`better-sqlite3`, `drizzle-orm`, `drizzle-kit`], [`^13.0.2`, `^0.45.4`, `^0.31.10`], [Eingebettete SQLite-DB (WAL) & Migrationen],
  [Sicherheit], [`argon2`], [`^0.45.1`], [Passwort-Hashing],
  [Kalender & iCal], [`svelte5plus-calendar`, `ical`], [`^0.5.5`, `^0.8.0`], [Kalender-UI & Parsen externer `.ics`-Feeds],
  [Qualität], [`eslint`, `prettier`, `svelte-check`], [`^10.4.1`, `^3.8.3`, `^4.6.0`], [Linting, Formatierung, Typprüfung],
  [Fonts & Container], [`@fontsource/*`, Docker], [`^5.3.0`, Multi-Stage], [Lokale Webfonts & Container-Deployment],
)

== Zentrale Design Patterns

- *Route-Group-Guard (`src/hooks.server.ts`):* Zentrale Authentifizierung für alle Routen unter `/(auth)` per Session-Cookie; setzt `event.locals.user` ohne `password_hash`.
- *Server-First & Progressive Enhancement:* Mutationen laufen über SvelteKit Form Actions; `Pending` (`src/lib/pending.ts`) ergänzt clientseitige Ladezustände und Bestätigungen.
- *Stale-While-Revalidate & Request Coalescing (`hwrical/courses.ts`):* Kursliste wird 1 h gecacht, parallele Anfragen teilen sich einen Request, bei Ausfall greift bis zu 7 Tage der letzte Stand.
- *Throttled Sync mit Backoff (`lessons/sync.ts`):* Stundenplan-Abruf max. alle 15 min pro Kurs, 2 min Pause nach Fehlern, transaktionales Upsert ohne Löschen vergangener Vorlesungen.
- *Singleton-Zustandsautomat (`pomodoro.svelte.ts`):* Reaktive `Pomodoro`-Klasse (`$state`) mit `localStorage`-Persistenz und Server-Validierung abgeschlossener Einheiten.

// ============================================================================
// KAPITEL 2: MODULE, KLASSEN & DATENMODELL
// ============================================================================

= Module, Klassen & Datenmodell

== Modul- und Routingstruktur

Interne Module unter `src/lib/` werden über das Subpath-Mapping `#lib/*` importiert. Serverseitiger Code ist strikt unter `src/lib/server/` gekapselt.

#table(
  columns: (28%, 72%),
  [Bereich], [Verantwortlichkeit],
  [`src/lib/server/db/`], [SQLite-Verbindung (`index.ts`) und Drizzle-Schema (`schema.ts`).],
  [`src/lib/server/auth/`], [`login`/`register` mit Argon2 (`authentication.ts`), Session-Tokens mit SHA-256 & `timingSafeEqual` (`session.ts`), Open-Redirect-Schutz (`redirect.ts`).],
  [`src/lib/server/hwrical/`], [Abruf von Kursliste und Stundenplan-iCal vom externen HWR-Feed.],
  [`src/lib/server/lessons/`], [Synchronisation (`sync.ts`), Parsing von Modulcode/Dozent/Pause (`parser.ts`), statische Ausgangsdaten (`baseline.ts`).],
  [`src/lib/server/modules/`], [Modulkataloge (`catalog.ts`), Übernahme & Vorlesungszuordnung (`personal.ts`), LE-Fortschritt (`progress.ts`), Übersicht (`overview.ts`).],
  [`src/lib/server/calendar/`], [Aggregation von Vorlesungen (`lessonsOf`) und sichtbaren Terminen (`eventsOf`).],
  [`src/lib/server/dashboard/`], [14-Tage-Agenda, Wochen-Fokuszeit, Semesterphasen-Erkennung, Selbststudien-Plan.],
  [`src/lib/server/ical/`], [RFC-5545-Feed-Export (`format.ts`, `Europe/Berlin`) und Token-Generator (`token.ts`).],
  [`src/lib/components/` & `src/lib/`], [UI-Komponenten (`Modal`, `ProgressBar`, `ProgressRing`, `Icon`), `Pomodoro`-Store, `Pending`-Helfer.],
  [`src/routes/`], [Öffentlich: `/`, `/login`, `/register`, `/health`, `/ical/[token].ics`. Geschützt unter `/(auth)`: `/dashboard`, `/calendar`, `/modules`, `/pomodoro`, `/settings`, `/logout`.],
  [`scripts/`], [Betriebsskripte: `migrate.js`, `create-user.js`, `set-asta.js`, `seed-demo.js`.],
)

*Klassen & Enums:* Der Code ist überwiegend funktional aufgebaut. Klassen existieren nur für gekapselten Zustand (`Pomodoro`, `Pending`) und domänenspezifische Fehler (`AuthenticationError`, `UsernameTakenError`, `InvalidCredentialsFormatError`). Das Enum `EventType` definiert die Termin-Sichtbarkeiten `private`, `public` (kursintern) und `global` (AStA).

== Datenmodell und Beziehungen

Das Schema (`src/lib/server/db/schema.ts`) umfasst *9 Tabellen*. Primärschlüssel sind UUID-Strings (außer Verknüpfungstabellen), Zeitstempel sind Integer-Timestamps. Schema-Änderungen werden über `drizzle-kit generate` als SQL-Migrationen unter `drizzle/` versioniert.

#table(
  columns: (18%, 27%, 55%),
  [Tabelle], [Schlüssel & Constraints], [Wesentliche Attribute & Zweck],
  [`course`], [PK: `id` \ Unique: `(study, course_part, cohort)`], [HWR-Kurs inkl. `synced_at` für das Sync-Intervall.],
  [`user`], [PK: `id`, Unique: `name`, `ical_token` \ FK: `course_id` (`SET NULL`)], [Benutzerkonto mit `password_hash`, `asta_member` und iCal-Feed-Optionen (`ical_lessons`, `ical_private`, `ical_public`).],
  [`session`], [PK: `id` \ FK: `userId` (`CASCADE`)], [Aktive Sessions mit SHA-256-`token_hash`.],
  [`module`], [PK: `id`, Unique: `(user_id, code)` \ FK: `user_id` (`CASCADE`)], [Persönliche Module mit `code`, `name`, `lp`, `presence_le`, `exam_le`, `self_study_le`.],
  [`lesson`], [PK: `id`, Unique: `(course_id, key)` \ FK: `course_id` (`CASCADE`)], [Archivierte & aktuelle Vorlesungen/Klausuren (`code`, `kind`, `title`, `location`, `starts_at`, `ends_at`).],
  [`lesson_assignment`], [PK: `(user_id, title)` \ FK: `user_id`, `module_id` (`CASCADE`)], [Manuelle Zuordnung eines Vorlesungstitels zu einem Modul (überschreibt Code-Matching).],
  [`module_pass`], [PK: `(user_id, module_id)` \ FK: `user_id`, `module_id` (`CASCADE`)], [Markiert bestandene Module (`passed_at`) für die ECTS-Berechnung.],
  [`pomodoro`], [PK: `id` \ FK: `user_id` (`CASCADE`), `module_id` (`SET NULL`)], [Fokus-/Pauseneinheiten (`type`, `planned_duration`, `started_at`, `ended_at`, `status`).],
  [`events`], [PK: `id` \ FK: `user_id` (`CASCADE`)], [Termine (`type`: `private`/`public`/`global`, `title`, `start`, `end`, `location`, `description`).],
)

*Zentrale Relationen auf einen Blick:*
#table(
  columns: (30%, 14%, 56%),
  [Beziehung], [Kardinalität], [Löschverhalten & Fachregel],
  [`course` → `user` / `lesson`], [`1 : N`], [Kurs weg → `user.course_id = NULL`, `lesson` wird gelöscht (`CASCADE`).],
  [`user` → `session` / `module` / `events` / `pomodoro`], [`1 : N`], [Benutzer weg → alle abhängigen Datensätze werden gelöscht (`CASCADE`).],
  [`module` → `pomodoro`], [`1 : N`], [Modul weg → Lernhistorie bleibt erhalten (`module_id = NULL`).],
  [`user` ↔ `module` (`module_pass`)], [`N : M`], [Speichert bestandene Module pro Benutzer (`CASCADE`).],
  [`user` ↔ `module` (`lesson_assignment`)], [`N : M`], [Verknüpft Vorlesungstitel manuell mit einem Modul (`CASCADE`); überschreibt automatisches `code`-Matching (`linkLessons`).],
)

*Berechtigungsmodell für Kalender-Termine (`events`):*
#table(
  columns: (20%, 26%, 27%, 27%),
  [Termintyp], [Sichtbarkeit (eventsOf)], [Erstellen (create)], [Löschen (DELETE /calendar)],
  [`private`], [Nur eigener Benutzer], [Jeder angemeldete Nutzer], [Nur Ersteller (`user_id`)],
  [`public` (kursintern)], [Nur Nutzer desselben Kurses (`course_id`)], [Jeder angemeldete Nutzer], [Nur Ersteller (`user_id`)],
  [`global` (AStA)], [Alle Nutzer (Präfix `AStA:`)], [Nur `asta_member = true` (`403` sonst)], [Jedes `asta_member = true` (`403` sonst)],
)

// ============================================================================
// KAPITEL 3: ONBOARDING, BUILD & TEST-SETUP
// ============================================================================

= Onboarding, Build & Test-Setup

== Voraussetzungen

- *Node.js >= 22.18* (im Docker-Image `node:26-slim`) und *npm*.
- *Native Build-Tools:* `python3`, `make`, C++-Compiler (für `better-sqlite3` und `argon2`).
- *Docker* (optional, für containerisierten Betrieb).

== Lokales Setup, Build und Docker

```sh
# 1. Installieren & lokale Konfiguration anlegen
npm ci
cp .env.example .env          # DATABASE_URL prüfen (z. B. ./data/database.sqlite)

# 2. Datenbank migrieren & optional Demo-Daten anlegen
mkdir -p data
npm run db:migrate
npm run db:seed-demo <benutzername> <passwort>
npm run db:set-asta <benutzername> on

# 3. Entwicklungsserver starten (http://localhost:5173)
npm run dev
```

*Produktions-Build & Docker:*
```sh
npm run build                 # Erzeugt Node-Server in build/
docker build -t hwr-novice .
docker run --name hwr-novice -p 3000:3000 \
  -e DATABASE_URL=/data/app.db -e TZ=Europe/Berlin \
  -v hwr-novice-data:/data hwr-novice
```
Beim Container-Start laufen Migrationen automatisch (`node scripts/migrate.js && exec node build`); ein `HEALTHCHECK` prüft regelmäßig `GET /health`.

== Qualitätssicherung & Tests

Aktuell ist *kein automatisiertes Unit- oder E2E-Test-Framework* eingerichtet. Die Qualitätssicherung erfolgt über statische Prüfungen vor jedem Commit/PR sowie manuelle Tests mit `db:seed-demo`:

```sh
npm run check                 # svelte-kit sync + TypeScript-/Svelte-Typprüfung
npm run lint                  # Prettier-Check + ESLint
npm run format                # Automatische Formatierung
```

== Umgebungsvariablen

#table(
  columns: (22%, 20%, 58%),
  [Variable], [Pflicht / Standard], [Zweck],
  [`DATABASE_URL`], [Pflicht], [Pfad zur SQLite-Datei (lokal z. B. `./data/database.sqlite`, Docker `/data/app.db`).],
  [`ORIGIN`], [Empfohlen (Prod)], [Öffentliche Basis-URL (`https://<deine-domain>`) für CSRF-Prüfung hinter Reverse Proxy.],
  [`TZ`], [Optional (`Europe/Berlin`)], [Zeitzone für Tagesgrenzen und Datumsberechnungen.],
  [`HOST` / `PORT`], [Optional (`0.0.0.0` / `3000`)], [Bind-Adresse und Port des Node-Servers im Container.],
  [`DEMO_NOW`], [Optional (`seed-demo.js`)], [Optionaler ISO-Zeitstempel für deterministische Demo-Daten.],
)

// ============================================================================
// KAPITEL 4: CODING-GUIDELINES
// ============================================================================

= Coding-Guidelines

Alle Regeln sind direkt aus `tsconfig.json`, `eslint.config.js`, `prettier.config.js`, `vite.config.ts` und `.github/workflows/deploy.yml` abgeleitet:

#table(
  columns: (24%, 76%),
  [Bereich], [Verbindliche Konvention],
  [TypeScript], [`strict: true`; explizite Typen statt implizitem `any`.],
  [Svelte 5], [Erzwungener Runes-Modus (`runes: true` in `vite.config.ts`): `$props()`, `$state()`, `$derived()` statt Svelte-4-Syntax.],
  [Formatierung (Prettier)], [Tabs (`useTabs: true`), Single Quotes, kein Trailing Comma, max. 100 Zeichen Zeilenbreite. Ignoriert: Lockfiles, `/static/`, `/drizzle/`.],
  [Linting (ESLint)], [Flat Config mit `@eslint/js`, `typescript-eslint`, `eslint-plugin-svelte` und `eslint-config-prettier` (`no-undef` deaktiviert wegen TS).],
  [Imports & Grenzen], [`#lib/*`-Alias nutzen; Datenbank- und Serverlogik strikt unter `src/lib/server/` bzw. `*.server.ts`.],
  [Namenskonventionen], [`PascalCase.svelte` (Komponenten), `camelCase` (Funktionen/Variablen), `*.svelte.ts` (Runes-Module), `snake_case` (DB-Spalten).],
  [Git & CI/CD], [Conventional Commits (`feat:`, `fix:`, `style:`, `docs:`, `perf:`). Feature-Branches per PR in `main`; automatische PR-Previews und `main`-Deployments über GitHub Actions.],
)

// ============================================================================
// KAPITEL 5: ARCHITECTURE DECISION RECORDS (ADRs)
// ============================================================================

= Architecture Decision Records (ADRs)

#adr-card(
  "ADR-001",
  "Svelte 5 und SvelteKit 3 als Full-Stack-Framework",
  "Akzeptiert",
  [Gesucht war ein Framework für reaktives Frontend und serverseitige Logik (Auth, DB, iCal) in einer kompakten Codebasis.],
  [Einsatz von SvelteKit 3 mit Svelte 5 (Runes-Modus) und TypeScript. Gewählt wegen hohem Entwicklungskomfort, vorhandener Team-Erfahrung und der technisch überzeugenden Full-Stack-Architektur (SSR, Route Groups, Form Actions).],
  [Getrennte SPA + REST-API (höherer Setup- und Typ-Synchronisationsaufwand); andere Meta-Frameworks wie Next.js/Nuxt (weniger Team-Erfahrung).],
  [(+) Schnelle Entwicklung, durchgängige Typsicherheit, Einzel-Container-Betrieb. (-) Sehr junge Hauptversionen; Drittanbieter-Pakete müssen Svelte-5-kompatibel sein.],
)

#adr-card(
  "ADR-002",
  "SQLite (better-sqlite3, WAL) mit Drizzle ORM",
  "Akzeptiert",
  [Strukturierte relationale Daten (Benutzer, Kurse, Module, Termine, Fokuszeiten) sollen mit minimalem Betriebsaufwand persistent gespeichert werden.],
  [Eingebettete SQLite-Datenbank im WAL-Modus mit Drizzle ORM und versionierten SQL-Migrationen auf einem persistenten Docker-Volume. Kein separater DB-Server nötig; typsichere, SQL-nahe Queries. `[TODO: Begründung manuell ergänzen, falls weitere Gründe gegen PostgreSQL vorlagen]`],
  [TypeORM (in Woche 1 initial getestet, wegen Konfigurations- und Typisierungs-Overhead nach 24 h verworfen); PostgreSQL/MySQL (mehr Infrastruktur-Overhead); Prisma.],
  [(+) Einfaches lokales Onboarding, sehr geringe Latenz, atomare Transaktionen. (-) Ausgelegt auf Single-Instance-Betrieb; natives Addon braucht Build-Tools im Dockerfile.],
)

#adr-card(
  "ADR-003",
  "Session-Auth mit Argon2, SHA-256-Token-Hash und Hook-Guard",
  "Akzeptiert",
  [Persönliche Studiendaten und AStA-Aktionen müssen geschützt und Sessions beim Logout sofort widerrufbar sein. Ursprüngliches Argon2-Hashing der Session-Tokens pro Request verlangsamte zudem die Seitenladezeiten.],
  [Passwörter werden mit Argon2 gehasht. Session-Cookies (`<id>:<uuid>`) werden serverseitig per schnellem SHA-256-Hash und `timingSafeEqual` gegen die `session`-Tabelle geprüft (ausreichend bei hoch-entropischen UUIDs). Zentraler Zugriffsschutz in `src/hooks.server.ts` für alle `/(auth)`-Routen.],
  [Stateless JWTs (kein sofortiger Logout ohne Sperrliste); Argon2 auch für Session-Tokens (Performance-Engpass bei jedem Request); Hochschul-SSO/OAuth `[TODO: Begründung manuell ergänzen, z. B. fehlende HWR-Schnittstelle]`.],
  [(+) Sofortiger Logout, schnelle Requests, Schutz gegen Timing-Angriffe und vergessene Auth-Checks. (-) Zwei lokale SQLite-Reads pro geschütztem Request.],
)

#adr-card(
  "ADR-004",
  "Lokales Stundenplan-Archiv mit fehlertolerantem Sync",
  "Akzeptiert",
  [Der externe HWR-iCal-Feed entfernt vergangene Vorlesungen und kann temporär ausfallen. Für Modulfortschritt und Semesterverlauf wird jedoch die gesamte Historie benötigt.],
  [Persistierung aller Vorlesungen in `lesson` inkl. statischer `BASELINE` als Startpunkt. On-Demand-Sync mit 15-min-Cooldown, 2-min-Fehler-Backoff und transaktionalem Upsert; nur zukünftige, entfallene Termine werden entfernt.],
  [Live-Abruf ohne Persistenz (Verlust der Historie, Ausfall bei Upstream-Störung); separater Cron-Worker (unnötiger Betriebsaufwand).],
  [(+) Vollständige Fortschritts- und Phasendaten sowie nutzbare App bei Feed-Ausfällen. (-) Statische `BASELINE`- und `CATALOGS`-Daten müssen für neue Semester gepflegt werden.],
)

#adr-card(
  "ADR-005",
  "Bewusster Verzicht auf LLM-Integration (Scope-Fokussierung)",
  "Akzeptiert",
  [In der frühen Konzeptionsphase wurde die Integration eines Large Language Models (LLM) als Zusatzfunktion erwogen. Gleichzeitig zeigte sich im Projektverlauf ein hoher Aufwand für die Kernfunktionen (Datenverknüpfungen, Berechtigungen, iCal-Sync, Dashboard).],
  [Vollständige Streichung des LLM-Features aus dem Produktumfang und konsequente Priorisierung der stabilen Kernfunktionen („Nicht jede gute Idee muss ins fertige Produkt“).],
  [Anbindung einer externen LLM-API oder lokaler Modelle (zusätzlicher Integrations-, Kosten-, Datenschutz- und Testaufwand bei begrenzter Projektlaufzeit).],
  [(+) Termingerechte Fertigstellung aller Kernfunktionen ohne externe API-Key-Abhängigkeiten oder laufende Modellkosten. (-) KI-gestützte Funktionen sind erst als spätere Erweiterung nach dem MVP umsetzbar.],
)
