// ============================================================================
// HWR Novice – Lessons Learned & RAID-Log (Sozialkompetenzen / ZuK im Team)
// A4 Querformat, Fokus auf Teamarbeit, Kommunikation & Projektorganisation
// ============================================================================

#set document(
  title: "HWR Novice – Lessons Learned & RAID-Log",
  author: "Team Gruppe F (HWR Berlin)",
  date: datetime(year: 2026, month: 11, day: 29),
)

// Farben & Design-Tokens
#let primary-color = rgb("#0f4c5c")
#let accent-color = rgb("#2b6cb0")
#let muted-color = rgb("#555b6e")
#let light-bg = rgb("#f4f7f9")
#let border-color = rgb("#cbd5e1")

// Typ-Farben für RAID-Badges
#let risk-bg = rgb("#fef2f2")
#let risk-fg = rgb("#991b1b")
#let action-bg = rgb("#eff6ff")
#let action-fg = rgb("#1e40af")
#let issue-bg = rgb("#fffbeb")
#let issue-fg = rgb("#92400e")
#let decision-bg = rgb("#ecfdf5")
#let decision-fg = rgb("#065f46")

#set text(
  font: ("Helvetica Neue", "Arial"),
  size: 8.6pt,
  lang: "de",
  fill: rgb("#1e293b"),
)

#set par(
  justify: false,
  leading: 0.55em,
  spacing: 0.65em,
)

#set page(
  paper: "a4",
  flipped: true,
  margin: (top: 1.8cm, bottom: 1.7cm, left: 1.5cm, right: 1.5cm),
  header: {
    set text(size: 8pt, fill: muted-color)
    grid(
      columns: (1fr, 1fr),
      align(left)[HWR Novice – Lessons Learned & RAID-Log],
      align(right)[Sozialkompetenzen (ZuK im Team), Gruppe F (HWR Berlin)],
    )
    v(-0.4em)
    line(length: 100%, stroke: 0.4pt + border-color)
  },
  footer: context {
    line(length: 100%, stroke: 0.4pt + border-color)
    v(-0.4em)
    set text(size: 8pt, fill: muted-color)
    grid(
      columns: (1fr, 1fr),
      align(left)[Projektzeitraum: Wo 1–5 (22.10.–22.11.2026) | Stand: 29.11.2026],
      align(right)[Seite #counter(page).display("1 von 1", both: true)],
    )
  },
)

// Überschriften
#set heading(numbering: "1.")

#show heading.where(level: 1): it => {
  v(0.2em)
  set text(size: 13.5pt, weight: "bold", fill: primary-color)
  block(below: 0.55em)[
    #it
    #v(-0.35em)
    #line(length: 100%, stroke: 1.1pt + primary-color)
  ]
}

#show heading.where(level: 2): it => {
  v(0.55em)
  set text(size: 10.5pt, weight: "bold", fill: rgb("#1e3a5f"))
  block(below: 0.35em, sticky: true, it)
}

// Inline-Code
#show raw.where(block: false): it => box(
  fill: light-bg,
  inset: (x: 2.5pt, y: 0.8pt),
  outset: (y: 0.8pt),
  radius: 2pt,
  text(font: ("Menlo", "DejaVu Sans Mono"), size: 7.8pt, it),
)

// Standard-Tabellen-Styling (farbige Kopfzeile + Zebra-Streifen)
#set table(
  stroke: 0.45pt + border-color,
  inset: (x: 5.5pt, y: 4.5pt),
  fill: (_, y) => if y == 0 { primary-color } else if calc.odd(y) { white } else { light-bg },
)

#show table.cell.where(y: 0): set text(fill: white, weight: "bold", size: 8.2pt)
#show table.cell: set text(size: 8.1pt)
#set table.cell(breakable: false)

// Badge-Helfer für RAID-Typen
#let badge(label, bg, fg) = box(
  fill: bg,
  stroke: 0.4pt + fg.lighten(60%),
  inset: (x: 4.5pt, y: 1.8pt),
  radius: 2pt,
)[#text(fill: fg, weight: "bold", size: 7.5pt)[#label]]

#let risk-badge = badge("Risk", risk-bg, risk-fg)
#let action-badge = badge("Action", action-bg, action-fg)
#let issue-badge = badge("Issue", issue-bg, issue-fg)
#let decision-badge = badge("Decision", decision-bg, decision-fg)

// ============================================================================
// DOKUMENTKOPF
// ============================================================================

#block(
  width: 100%,
  fill: light-bg,
  stroke: (left: 3pt + primary-color, rest: 0.5pt + border-color),
  inset: (x: 10pt, y: 7pt),
  radius: 3pt,
  below: 0.7em,
)[
  #grid(
    columns: (1fr, auto),
    align(left)[
      #text(size: 14.5pt, weight: "bold", fill: primary-color)[HWR Novice – Lessons Learned & RAID-Log] \
      #text(size: 8.5pt, fill: muted-color)[Team-Retrospektive, Kommunikation & Projektsteuerung im Projekt „HWR Novice“ (Gruppe F: Melvin Focke, Finn Margraf, Oleksii Khmara, Marc-Michel Münch)]
    ],
    align(right + horizon)[
      #text(size: 8.2pt, fill: muted-color)[Projektlaufzeit: Wo 1–5 \ (22.10.–22.11.2026)]
    ],
  )
]

// ============================================================================
// TEIL 1: LESSONS LEARNED
// ============================================================================

= Lessons Learned (Team-Retrospektive)

Die folgenden fünf Lessons Learned reflektieren zentrale Erfahrungen aus der Zusammenarbeit, Kommunikation und Organisation im Projektverlauf von *HWR Novice*.

#table(
  columns: (13%, 15%, 22%, 13%, 17%, 21%),
  align: left + top,
  table.header(
    [Woche / Ereignis],
    [Was lief schief?],
    [Ursache: Warum ist das passiert? (5-Why)],
    [Auswirkung],
    [Das machen wir nächstes Mal anders],
    [Lesson Learned (Wenn-Dann-Damit)],
  ),

  // LL1 – Unterschiedliche Vorkenntnisse & Rollenklärung
  [*LL1 · Wo 1* \ Unterschiedliche Vorkenntnisse & Rollenklärung],
  [Unterschiedliche Erfahrungsstände und Arbeitsweisen im Team führten zu Beginn zu Unsicherheit, Abstimmungsreibungen und einem holprigen Einstieg.],
  [*1)* Einzelne Teammitglieder kamen nur langsam in die Umsetzung. → *2)* Aufgaben passten anfangs nicht immer zu den jeweiligen Vorkenntnissen. → *3)* Stärken und Erfahrungsstände wurden vorab nicht offen besprochen. → *4)* Rollen und Zuständigkeiten blieben zunächst unscharf. → *5)* Es fehlte ein gemeinsames Kick-off-Gespräch zur Kompetenz- und Rollenverteilung.],
  [Verzögerter Einstieg, unnötige Nacharbeit durch unterschiedliche Arbeitsweisen und zunächst ungleiche Einbindung im Team.],
  [Das *Gesamtteam* klärt in *Wo 1* im Kick-off offen Stärken, Erfahrungsstände und Lernziele; die *Teamkoordination* hält die Rollen- und Aufgabenverteilung bis Ende *Wo 1* verbindlich fest.],
  [Wenn ein Team mit unterschiedlichen Vorkenntnissen startet, dann führt die Teamkoordination in Woche 1 ein offenes Kompetenz- und Rollengespräch mit allen Mitgliedern durch, damit Aufgaben stärkenbasiert verteilt und alle produktiv eingebunden werden.],

  // LL2 – Startschwierigkeiten & Verbindlichkeit
  [*LL2 · Wo 2* \ Verzögerter Start & geringe Verbindlichkeit],
  [Nach dem ersten Projektstart kam es in Woche 2 zu einer mehrtägigen Stillstandsphase; Aufgaben wurden aufgeschoben und blieben ohne feste Fristen liegen.],
  [*1)* In Woche 2 ging das Projekt kaum voran. → *2)* Aufgaben wurden aufgeschoben (Prokrastination). → *3)* Es fehlten verbindliche Zwischenziele mit konkreten Terminen. → *4)* Der Rückstand wurde im Team zunächst nicht offen angesprochen. → *5)* Es gab keinen festen wöchentlichen Abstimmungstermin zur Verbindlichkeitsprüfung.],
  [Erhöhter Zeitdruck in der zweiten Projekthälfte und spürbarer Stress kurz vor dem Abgabetermin.],
  [Die *Projektleitung* vereinbart ab *Wo 1* verbindliche Wochenziele mit klaren Zuständigkeiten und moderiert zu Wochenbeginn ein kurzes Status-Check-in (15 Min.), in dem Verzögerungen offen besprochen werden.],
  [Wenn in einem Teamprojekt die Verbindlichkeit nach dem Start nachlässt, dann vereinbart die Projektleitung ab Woche 1 wöchentliche Zwischenziele und kurze Status-Check-ins, damit Prokrastination früh offen angesprochen und Endspurt-Druck vermieden wird.],

  // LL3 – Erwartungsmanagement & Scope Creep (LLM-Idee)
  [*LL3 · Wo 2* \ Zu ambitionierte Ziele & Erwartungsmanagement],
  [Im Team entstand die Idee, zusätzlich ein KI-Sprachmodell (LLM) zu integrieren, obwohl bereits die Kernfunktionen der Studienplattform das Zeitbudget voll auslasteten.],
  [*1)* Der geplante Umfang drohte den Zeitrahmen zu sprengen. → *2)* Zusatzideen wurden aufgenommen, ohne den Aufwand realistisch einzuschätzen. → *3)* Es fehlte ein gemeinsames Verständnis über zwingende Kernziele. → *4)* Anforderungen wurden nicht gemeinsam priorisiert. → *5)* Der Wunsch nach möglichst vielen Ideen überwog eine realistische Zielvereinbarung.],
  [Risiko, den Abgabetermin zu verfehlen oder Kernfunktionen unfertig abzugeben; erst der bewusste gemeinsame Verzicht auf die Zusatzidee sicherte den Projekterfolg.],
  [Das *Gesamtteam* priorisiert unter Moderation der *Projektleitung* bereits in *Wo 1* alle Ideen nach Muss- und Kann-Zielen und einigt sich verbindlich auf einen realistischen Kernumfang.],
  [Wenn im Team viele ambitionierte Ideen entstehen, dann priorisiert die Projektleitung mit dem Team in Woche 1 alle Anforderungen nach Muss- und Kann-Zielen, damit realistische Erwartungen herrschen und der Kernumfang termingerecht fertiggestellt wird.],

  // LL4 – Unterschätzte Komplexität & Abstimmung an Schnittstellen
  [*LL4 · Wo 3–5* \ Unterschätzter Aufwand & Schnittstellen-Abstimmung],
  [Bei eng verknüpften Aufgabenbereichen (z. B. Nutzerrechte, Sichtbarkeiten von Terminen und Oberfläche) wurde der Abstimmungs- und Änderungsaufwand deutlich unterschätzt.],
  [*1)* Gegen Projektende waren viele Nachbesserungen nötig. → *2)* Teilbereiche passten bei der Zusammenführung nicht auf Anhieb zusammen. → *3)* Abhängigkeiten zwischen den Aufgaben wurden zu spät gemeinsam durchgesprochen. → *4)* Zeitplanungen waren zu optimistisch und enthielten kaum Puffer. → *5)* Komplexe Schnittstellenaufgaben wurden zu lange isoliert statt im engen Austausch bearbeitet.],
  [Mehrfache Überarbeitungen, zusätzliche Abstimmungsschleifen und Zeitverlust in der Abschlussphase.],
  [Die *Bereichsverantwortlichen* planen ab *Wo 2* bei übergreifenden Aufgaben feste Zeitreserven ein und stimmen Schnittstellen in kurzen, regelmäßigen Zwischenreviews gemeinsam ab.],
  [Wenn Aufgaben mehrerer Teammitglieder eng ineinandergreifen, dann planen die Bereichsverantwortlichen ab Woche 2 feste Zeitreserven und frühe Zwischenabstimmungen ein, damit Missverständnisse rechtzeitig geklärt und Nacharbeiten reduziert werden.],

  // LL5 – Arbeitslastverteilung & Kommunikation bei Engpässen
  [*LL5 · Wo 4–5* \ Ungleiche Arbeitslast & Endspurt-Druck],
  [In der Schlussphase ballte sich ein Großteil der offenen Aufgaben auf wenige Tage und verteilte sich spürbar ungleichmäßig auf die Teammitglieder.],
  [*1)* Einzelne Teammitglieder übernahmen kurz vor Abgabe sehr viele Restaufgaben. → *2)* Offene Punkte wurden erst spät vollständig sichtbar. → *3)* Es fehlte eine laufende Übersicht über die aktuelle Auslastung im Team. → *4)* Überlastung oder Unterstützungsbedarf wurden nicht frühzeitig aktiv gemeldet. → *5)* Ein regelmäßiger Lastausgleich war im Teamprozess nicht fest verankert.],
  [Hohe Belastung Einzelner im Endspurt und weniger Zeit für gemeinsames Testen, Feedback und Reflexion.],
  [Die *Teamkoordination* pflegt ab *Wo 2* eine gemeinsame Aufgabenübersicht und fragt im wöchentlichen Check-in aktiv nach Auslastung und Unterstützungsbedarf, um Aufgaben rechtzeitig umzuverteilen.],
  [Wenn sich im Projektverlauf Engpässe bei einzelnen Teammitgliedern abzeichnen, dann prüft die Teamkoordination ab Woche 2 im wöchentlichen Check-in aktiv die Auslastung und verteilt Aufgaben um, damit die Belastung fair bleibt und Qualität gesichert wird.],
)

// ============================================================================
// TEIL 2: RAID-LOG
// ============================================================================

#pagebreak()

= RAID-Log (Risks, Actions, Issues, Decisions)

== Bewertungslegende (Risikobewertung: EW × A)

Risiken werden über das Produkt aus *Eintrittswahrscheinlichkeit (EW)* und *Auswirkung (A)* auf einer Skala von 1 bis 5 bewertet (`Score = EW × A`, Wertebereich 1–25):

#table(
  columns: (13%, 17.4%, 17.4%, 17.4%, 17.4%, 17.4%),
  align: left + top,
  [Skala], [1 – Sehr niedrig], [2 – Niedrig], [3 – Mittel], [4 – Hoch], [5 – Sehr hoch],
  [*EW* (Eintritt)], [Sehr unwahrscheinlich (< 10 %)], [Unwahrscheinlich (10–25 %)], [Möglich (25–50 %)], [Wahrscheinlich (50–75 %)], [Fast sicher (> 75 %)],
  [*A* (Auswirkung)], [Vernachlässigbar (kaum spürbar)], [Gering (kleiner Mehraufwand)], [Spürbar (Teilbereich verzögert)], [Stark (Teamziel / Termin gefährdet)], [Kritisch (Projektabbruch / Konflikt)],
  [*Risikostufe*], table.cell(colspan: 2)[*1–6:* Niedrig (beobachten)], table.cell(colspan: 2)[*8–12:* Mittel (aktiv steuern)], [*15–25:* Hoch (sofort handeln)],
)

== RAID-Übersicht (3 Risk/Action-Paare & 3 Issue/Decision-Paare)

#table(
  columns: (5.5%, 9.5%, 35%, 13%, 10%, 13%, 6.5%, 9%),
  align: (center, center, left, left, center, left, center, center),
  table.header([ID], [Typ], [Beschreibung], [Wert / Bezug], [Strategie], [Verantw.], [Frist], [Status]),

  // Paar 1: R1 + A1 (Vorkenntnisse & Rollenverteilung)
  [*R1*], [#risk-badge],
  [Unterschiedliche Vorkenntnisse und Arbeitsweisen im Team führen zu Unsicherheit, Blockaden und einer ungleichen Beteiligung an den Aufgaben.],
  [`EW 4 × A 4 = 16`], [–], [Teamkoordination], [Wo 1], [Mitigiert],

  [*A1*], [#action-badge],
  [Stärken und Erfahrungsstände im Kick-off offen klären und klare Rollen- sowie Aufgabenpakete anhand individueller Kompetenzen verteilen.],
  [zu R1], [vermindern], [Gesamtteam], [Wo 1], [Erledigt],

  // Paar 2: R2 + A2 (Komplexität & Abstimmung im Team)
  [*R2*], [#risk-badge],
  [Zu optimistische Aufwandsschätzungen und späte Abstimmungen bei übergreifenden Aufgaben (Rechte, Datenverknüpfungen, Oberfläche) erzeugen Mehrarbeit und Zeitdruck.],
  [`EW 4 × A 4 = 16`], [–], [Bereichsverantwortliche], [Wo 3], [Mitigiert],

  [*A2*], [#action-badge],
  [Iterative Arbeitsweise mit Zeitreserven vereinbaren und regelmäßige kurze Abstimmungen zur Harmonisierung der einzelnen Komponenten durchführen.],
  [zu R2], [vermindern], [Gesamtteam], [Wo 4], [Erledigt],

  // Paar 3: R3 + A3 (Ungleiche Arbeitslast & Überlastung)
  [*R3*], [#risk-badge],
  [Fehlende Transparenz über offene Aufgaben und individuelle Auslastung führt in der Schlussphase zu Überlastung Einzelner und Qualitätsverlust.],
  [`EW 4 × A 3 = 12`], [–], [Teamkoordination], [Wo 4], [Mitigiert],

  [*A3*], [#action-badge],
  [Offene Aufgaben gemeinsam transparent halten, Unterstützungsbedarf frühzeitig im Team ansprechen und Restaufgaben gezielt aufteilen.],
  [zu R3], [vermindern], [Gesamtteam], [Wo 5], [Erledigt],

  // Paar 4: I1 + D1 (Startschwierigkeiten & Prokrastination)
  [*I1*], [#issue-badge],
  [Nach dem ersten Projektstart stagniert der Fortschritt in Woche 2 durch Prokrastination und fehlende Verbindlichkeit bei den Arbeitspaketen.],
  [Kritisch (Termin)], [–], [Projektleitung], [Wo 2], [Geschlossen],

  [*D1*], [#decision-badge],
  [Klare und offene Ansprache im Team sowie Festlegung verbindlicher Aufgabenpakete mit festen Verantwortlichen und konkreten nächsten Schritten.],
  [zu I1], [–], [Gesamtteam], [Wo 2], [Umgesetzt],

  // Paar 5: I2 + D2 (Scope Creep / LLM-Idee)
  [*I2*], [#issue-badge],
  [Die ursprüngliche Idee, zusätzlich ein KI-Sprachmodell (LLM) einzubinden, übersteigt das Zeitbudget und gefährdet die rechtzeitige Fertigstellung der Kernfunktionen.],
  [Kritisch (Umfang)], [–], [Projektleitung], [Wo 2], [Geschlossen],

  [*D2*], [#decision-badge],
  [Bewusste Reduktion des Projektumfangs (Verzicht auf das LLM) und klare Priorisierung der Kernfunktionen („Nicht jede gute Idee muss ins fertige Produkt“).],
  [zu I2], [–], [Gesamtteam], [Wo 2], [Umgesetzt],

  // Paar 6: I3 + D3 (Uneinheitliche Arbeitsweisen & frühe Kurskorrektur)
  [*I3*], [#issue-badge],
  [Unterschiedliche Arbeitsweisen, Werkzeuge und eine frühe Kurskorrektur sorgen in Woche 1 für unnötige Abstimmungsreibung und Doppelarbeit im Team.],
  [Mittel (Teamarbeit)], [–], [Teamkoordination], [Wo 1], [Geschlossen],

  [*D3*], [#decision-badge],
  [Einigung auf gemeinsame, verbindliche Arbeitsstandards und direkte Abstimmung im Team vor größeren Richtungsentscheidungen.],
  [zu I3], [–], [Gesamtteam], [Wo 1], [Umgesetzt],
)
