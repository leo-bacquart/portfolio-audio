---
layout: doc
aside: true
---

# Synthétiseur Hybride 6 Voix — Mutable Instruments Ambika

::: tip Statut : Assemblage des cartes voix & préparation banc de test — mise sous tension prévue en décembre 2026
Architecture distribuée 6 voix polyphoniques / multitimbrales : carte mère numérique + cartes voix analogiques indépendantes (**Polivoks**, **SVF**, **4P**, **SMR-4**).
:::

![Carte voix analogique Polivoks assemblée — Mutable Instruments Ambika](/img/ambika-polivoks-front.webp)

## Réalisations Techniques & Méthodologie

* **Assemblage Through-Hole :** Peuplement des cartes voix (filtres analogiques, **Polivoks** assemblé, **SVF / 4P** en cours) ; contrôle visuel et électrique des soudures, respect de l'orientation des composants polarisés et manipulation sous contraintes ESD.
* **Ingénierie & Sourcing BOM :** Lecture des schémas électroniques, sélection des références et équivalences composants chez **Farnell** et **Retroamplis**, gestion des tolérances critiques.
* **Stratégie de Validation :** Approvisionnement d'une carte mère et d'une double carte voix **SMR-4** pré-assemblées comme référence fonctionnelle (*Golden Sample*) afin de valider le bus **SPI** (`ATmega644p` ↔ `ATmega328p`) et d'isoler tout défaut matériel lors de la mise sous tension des cartes assemblées à la main.

![Cartes voix Ambika en cours d'assemblage sur poste de travail](/img/ambika-other-front.webp)
![Cartes voix Ambika en cours d'assemblage sur poste de travail, arrière](/img/ambika-voicecards-back.webp)

## Étapes de finalisation

1. Réception de la carte mère et de la carte étalon **SMR-4** pour validation des rails d'alimentation et de la communication SPI.
2. Finalisation de la pose des composants manquants et des connecteurs empilables (*stackable headers*) sur les cartes voix.
3. Calibration analogique des trimmers par comparaison avec la carte de référence et test multitimbral.

## Roadmap évolutive (Firmware & Écosystème logiciel)

Pistes que je compte explorer une fois le matériel validé, comme terrain d'apprentissage du C++ embarqué et de l'audio :

1. Firmware custom embarqué (**C++ AVR**)
   - **Support *MPE* natif :** Refonte du dispatcher MIDI, en prenant en compte les limitations du hardware existant	 
   - **Nouveaux oscillateurs DSP :** Développement d'algorithmes de synthèse temps réel (formes d'ondes *PolyBLEP*, *wavefolding*) optimisés.
2. Utilitaire **CLAP/VST3** (**C++ JUCE**)
   - Développement d'une interface de contrôle bidirectionnelle via **MIDI SysEx** permettant le pilotage des paramètres en temps réel, et gestion de la banque de patchs depuis un DAW.