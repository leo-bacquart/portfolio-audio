---
layout: doc
aside: true
---

# Synthétiseur Hybride 6 Voix — Mutable Instruments Ambika

::: tip Statut : 5 cartes voix assemblées — mise sous tension prévue en décembre 2026
Architecture distribuée 6 voix polyphoniques / multitimbrales : carte mère numérique + cartes voix hybrides indépendantes (**Polivoks**, **SVF**, **4P**, **SMR-4**).

Configuration : 5 cartes voix assemblées à la main + 1 carte **SMR-4** double (2 voix), soit 7 voix disponibles, dont 6 actives à la fois (maximum géré par l'Ambika).
:::

![Carte voix Polivoks assemblée — Mutable Instruments Ambika](/img/ambika-polivoks-front.webp)

## Réalisations Techniques & Méthodologie

* **Assemblage Through-Hole :** Peuplement de 5 cartes voix, terminé le 3 décembre 2026 ; contrôle visuel et électrique des soudures, respect de l'orientation des composants polarisés et manipulation sous contraintes ESD.
* **Schémas & Sourcing BOM :** Lecture des schémas électroniques, sélection des références et équivalences composants chez **Farnell** et **Retroamplis**, gestion des tolérances critiques et des substitutions de composants (voir le journal ci-dessous).
* **Stratégie de Validation :** Approvisionnement d'une carte mère et d'une carte voix **SMR-4** double (deux voix) pré-assemblées comme référence fonctionnelle (*Golden Sample*) afin de valider le bus **SPI** (`ATmega644p` ↔ `ATmega328p`) et d'isoler tout défaut matériel lors de la mise sous tension des cartes assemblées à la main.

![Cartes voix Ambika assemblées sur poste de travail](/img/ambika-other-front.webp)
![Carte voix Ambika assemblée sur poste de travail, arrière](/img/ambika-voicecard-back.webp)

## Journal de mise au point

**3 décembre 2026 — 5 cartes voix assemblées**

La BOM demandait des condensateurs polystyrène de 220 pF, aujourd'hui rares et coûteux. Je les ai remplacés par des céramiques **C0G / NP0** (TDK `FA28C0G2A221JNU00`, 100 V, ±5 %, pas de 5 mm), dont la stabilité en température et en tension convient à un circuit de filtre, contrairement aux céramiques X7R.

## Étapes de finalisation

1. Réception de la carte mère et de la carte étalon **SMR-4** pour validation des rails d'alimentation et de la communication SPI.
2. Calibration analogique des trimmers par comparaison avec la carte de référence et test multitimbral.

## Perspectives (Firmware & Écosystème logiciel)

Pistes que je compte explorer une fois le matériel validé, comme terrain d'apprentissage du C++ embarqué et de l'audio :

1. Firmware custom embarqué (**C++ AVR**)
   - **Support *MPE* natif :** Refonte du dispatcher MIDI, en prenant en compte les limitations du hardware existant.
   - **Nouveaux oscillateurs :** Algorithmes de synthèse temps réel (formes d'ondes à aliasing réduit, wavefolding), dans les limites de calcul de l'`ATmega328p`.
2. Utilitaire **CLAP/VST3** (**C++ JUCE**)
   - Développement d'une interface de contrôle bidirectionnelle permettant le pilotage des paramètres en temps réel, et gestion de la banque de patchs depuis un DAW via MIDI (CC/NRPN, SysEx).