---
layout: doc
aside: true
---
# Clavier Split Programmable — Lily58 
::: tip Statut : Opérationnel
Clavier mécanique ergonomique split 58 touches : double microcontrôleur RP2040 Sea Picro, écrans OLED, liaison inter-cartes TRRS et configuration QMK sur-mesure.
:::

<!-- ![Clavier split Lily58 assemblé avec écrans OLED actifs](/img/lily58.jpg) -->

## Réalisations Techniques

* **Assemblage Hardware :** Soudure des deux demi-claviers ergonomiques, montage sur supports des microcontrôleurs et écrans OLED, câblage de la liaison série/I2C inter-cartes (TRRS) et test de la matrice.
* **Configuration QMK & Keymap en C :** Écriture d'une *keymap* personnalisée (`keymap.c`, `rules.mk`, `config.h`) gérant les couches de navigation et l'affichage dynamique sur OLED, suivie de la compilation et du flashage des deux microcontrôleurs
* **Implémentation USB MIDI :** Création de couches (*layers*) MIDI dédiées (envoi de messages Note On/Off, changement d'octaves, contrôles) transformant le clavier en contrôleur MIDI *class-compliant* pour synthétiseurs hardware et DAW.

<!-- ![Face arrière du PCB clavier split Lily58 assemblé](/img/lily58-back.jpg) -->