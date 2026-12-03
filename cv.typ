// Configuration générale du document (Page A4, marges compactes)
#set page(
  paper: "a4",
  margin: (x: 12mm, y: 10mm),
)

// Typographie moderne et lisible
#set text(
  font: ("Inter", "Liberation Sans", "DejaVu Sans"),
  size: 8.7pt,
  fill: rgb("#1f2937"),
  lang: "fr",
)

#set par(
  leading: 0.48em,
  justify: false,
)

// Couleurs
#let accent = rgb("#2563eb")
#let muted = rgb("#4b5563")
#let border-color = rgb("#e5e7eb")

// Style des liens cliquables
#show link: it => text(fill: accent, weight: "medium", it)

// Fonction pour les titres de section
#let section(title) = {
  v(5.5pt)
  text(size: 9.8pt, weight: "bold", fill: accent, upper(title))
  v(-4pt)
  line(length: 100%, stroke: 0.7pt + border-color)
  v(2.5pt)
}

// Fonction pour un bloc Projet / Expérience / Formation
#let entry(title, subtitle: none, date: none, link-text: none, link-url: none, bullets) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    [
      #text(weight: "bold", size: 9.1pt, title)
      #if subtitle != none [ #text(fill: muted)[— #subtitle] ]
      #if link-url != none [ #h(4pt) • #link(link-url)[#link-text] ]
    ],
    align(right)[
      #if date != none [ #text(size: 8.4pt, style: "italic", fill: muted, date) ]
    ]
  )
  v(1pt)
  for b in bullets [
    #pad(left: 7pt)[• #b]
    #v(0.5pt)
  ]
  v(2.5pt)
}

// ============================================================================
// EN-TÊTE
// ============================================================================

#grid(
  columns: (1fr, auto),
  align: (left, right),
  [
    #text(size: 17.5pt, weight: "bold", fill: rgb("#111827"))[Léo Bacquart] \
    #v(1pt)
    #text(size: 9.4pt, weight: "semibold", fill: accent)[Développeur Logiciel • Audio & Électronique]
  ],
  [
    #text(size: 8.4pt, fill: muted)[
      Paris / Île-de-France \
      #link("mailto:leo@bacqu.art")[leo\@bacqu.art] \
      #link("https://bacqu.art")[*bacqu.art*] • #link("https://github.com/leo-bacquart")[github.com/leo-bacquart]
    ]
  ]
)

#v(4pt)

// Encadré Disponibilité
#block(
  width: 100%,
  fill: rgb("#f3f4f6"),
  stroke: (left: 2.5pt + accent),
  inset: (x: 7pt, y: 4.5pt),
  radius: 2pt,
)[
  #text(size: 8.4pt)[
    *Disponibilité :* Immédiate et à temps plein — Poste junior (CDI / CDD), avec possibilité d'immersion préalable (*PMSMP* de 1 à 4 semaines via France Travail, sans rémunération à la charge de l'entreprise) en vue d'un recrutement.
  ]
]

#v(4pt)

// Accroche
#text(size: 8.6pt)[
  Profil de développeur logiciel avec *2,5 ans d'expérience en production*, formé au *développement web full-stack (HETIC)* ainsi qu'au langage *C bas niveau (École 42)*, et utilisateur quotidien de *Linux*. Passionné par les instruments électroniques, je recherche aujourd'hui un *poste en CDI/CDD* — éventuellement précédé d'une *immersion (PMSMP)* en vue d'une embauche — en développement logiciel ou dans le matériel musical, pour progresser aux côtés d'une équipe (développement logiciel/embarqué, tests, assemblage ou support technique) en m'appuyant sur mes compétences en code et mes premiers montages DIY.
]

// ============================================================================
// PROJETS TECHNIQUES & DIY
// ============================================================================
#section("Projets Techniques & DIY")

#entry(
  "Synthétiseur Hybride 6 Voix — Mutable Instruments Ambika",
  date: "En cours (déc. 2026)",
  link-text: "bacqu.art/ambika",
  link-url: "https://bacqu.art/ambika",
  (
    [Assemblage traversant (*through-hole*) de 5 cartes voix à filtres analogiques (*Polivoks*, *SVF*, *4P*), sourcing des composants (BOM) et contrôle de continuité/alimentation au multimètre avant mise sous tension.],
    [Mise en place d'une validation matérielle par carte de référence (*Golden Sample* *SMR-4*) et préparation d'évolutions logicielles en *C++ AVR*.],
  )
)

#entry(
  "Clavier Split Programmable — Lily58",
  date: "Opérationnel",
  link-text: "bacqu.art/lily58",
  link-url: "https://bacqu.art/lily58",
  (
    [Soudure complète des deux demi-claviers ergonomiques (double microcontrôleur *RP2040 Sea Picro*, écrans OLED, liaison TRRS).],
    [Écriture d'une configuration *QMK* sur mesure en *C* avec création de couches dédiées transformant le clavier en contrôleur *USB MIDI class-compliant*.],
  )
)

// ============================================================================
// BASES ACTUELLES & COMPÉTENCES TRANSFÉRABLES
// ============================================================================
#section("Bases Actuelles & Compétences Transférables")

#pad(left: 7pt)[
  • *Atelier & Électronique :* Soudure traversante (*through-hole*), dessoudage, manipulation ESD, lecture de schémas et nomenclatures (BOM), tests de continuité et de tension au multimètre. \
  #v(1pt)
  • *Développement Logiciel :* Langage *C* (gestion mémoire, pointeurs, algorithmique), *C\#*, développement web full-stack, Git, notions en *C++*. \
  #v(1pt)
  • *Environnement Linux & MIDI :* Usage quotidien de *Linux* (CLI, scripting Bash), firmware *QMK*, protocole *USB MIDI* *class-compliant*. \
  #v(1pt)
  • *Langues :* Français (natif), Anglais (excellent à l'écrit, très bon à l'oral).
]

// ============================================================================
// PARCOURS PROFESSIONNEL
// ============================================================================
#section("Parcours Professionnel")

#entry(
  "Développeur Web Full-stack",
  subtitle: "Freelance (activité clôturée)",
  date: "Juin 2026 – Nov. 2026",
  link-text: "Exemple de réalisation",
  link-url: "https://junebrokate.com",
  (
    [Réalisation de sites vitrine pour musiciens, restaurateurs : *AstroJS*, de la maquette à la mise en production et la maintenance.],
    [Gestion autonome de projets clients : cahier des charges, estimation, délais tenus, support après livraison.],
  )
)

#entry(
  "Développeur Web Fullstack / Software (en alternance)",
  subtitle: "Maya Consulting",
  date: "Sept. 2023 – Juil. 2025 (2 ans)",
  (
    [Développement web full-stack, intégration et maintenance d'un portail web lié à une application de GED (M-Files).],
    [Développement en *C\#* d'applications VAF (*Vault Application Framework*) pour l'interfaçage et l'automatisation du logiciel M-Files.],
  )
)

// ============================================================================
// FORMATION
// ============================================================================
#section("Formation")

#entry(
  "Cursus Développement C & Environnement Unix",
  subtitle: "42 Paris",
  date: "Août 2025 – Juin 2026",
  (
    [Validation de la Piscine et début du tronc commun : algorithmique, gestion mémoire en C, environnement CLI Linux, autonomie et *peer-learning*.],
  )
)

#entry(
  "Formation Développeur Web (en alternance), Niveau Bac+3",
  subtitle: "HETIC (Montreuil)",
  date: "2022 – 2025",
  (
    [Architecture et développement web full-stack, bases de données SQL/NoSQL, API REST, versioning Git et gestion de projet Agile.],
  )
)