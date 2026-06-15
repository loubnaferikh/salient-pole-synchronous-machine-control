# Commande vectorielle d’une machine synchrone à pôles saillants sous MATLAB/Simulink

## Présentation

Ce projet présente la **modélisation**, la **commande vectorielle** et la **simulation** d’une **machine synchrone à pôles saillants (MSPS)** alimentée par un **onduleur de tension à modulation de largeur d’impulsions (MLI-VSI)**.

L’objectif est d’analyser le comportement de la machine en **boucle ouverte**, en **boucle fermée**, puis lors d’un **test d’inversion de vitesse avec variation de charge**.

Le travail a été réalisé sous **MATLAB/Simulink**.

---

## Objectifs du projet

Les objectifs principaux de ce projet sont :

- modéliser la machine synchrone à pôles saillants dans le repère de Park `(d, q)` ;
- mettre en œuvre une stratégie de **commande vectorielle** ;
- assurer le **découplage flux-couple** ;
- réguler les grandeurs électriques et mécaniques de la machine ;
- étudier le comportement du système en boucle ouverte et en boucle fermée ;
- analyser la robustesse de la commande lors d’une inversion de vitesse avec charge ;
- interpréter les résultats de simulation obtenus sous Simulink.

---

## Principe général

La machine synchrone à pôles saillants se caractérise par une différence entre l’inductance directe et l’inductance en quadrature :

```text
Ld > Lq
```

Cette différence introduit un couple de saillance, ce qui rend la commande plus spécifique qu’une machine synchrone à rotor cylindrique.

La commande vectorielle permet de contrôler séparément :

- le **flux**, principalement à travers le courant direct `id` et le courant d’excitation `if` ;
- le **couple électromagnétique**, principalement à travers le courant en quadrature `iq`.

---

## Modèle Simulink

Le modèle Simulink principal est disponible dans :

```text
model/msps_vector_control_model.slx
```

Le modèle contient les principaux blocs suivants :

- bloc de découplage ;
- transformation de Park inverse ;
- onduleur triphasé de tension ;
- modèle de la machine synchrone à pôles saillants ;
- bloc électrique de la machine ;
- bloc mécanique de la machine ;
- transformation de Park ;
- boucle de régulation de vitesse ;
- boucle de régulation du courant d’excitation.

---

## Script MATLAB des paramètres

Le script MATLAB contenant les paramètres de simulation est disponible dans :

```text
scripts/msps_parameters.m
```

Ce script initialise les paramètres utilisés par le modèle Simulink, notamment :

- la puissance nominale `Pn` ;
- la tension statorique nominale `Vsn` ;
- le courant statorique nominal `Isn` ;
- la fréquence nominale `f_nom` ;
- le nombre de paires de pôles `p` ;
- la résistance statorique `Rs` ;
- les inductances `Ld`, `Lq` et `Lmd` ;
- les paramètres du circuit d’excitation `Vf`, `Rf`, `Lf` et `if0` ;
- le moment d’inertie `J` ;
- le coefficient de frottement visqueux `fr` ;
- la tension du bus continu `Vdc`.

Avant de lancer la simulation, le script doit être exécuté dans MATLAB :

```matlab
run("scripts/msps_parameters.m")
```

---

## Structure du dépôt

```text
.
├── README.md
├── model/
│   └── msps_vector_control_model.slx
├── scripts/
│   └── msps_parameters.m
├── docs/
│   └── report.pdf
└── screenshots/
    ├── open_loop_main.png
    ├── closed_loop_main.png
    ├── decoupling_block.png
    ├── inverse_park_block.png
    ├── inverter_block.png
    ├── msps_block.png
    ├── park_block.png
    ├── electrical_block.png
    ├── mechanical_block.png
    ├── open_loop_speed.png
    ├── open_loop_torque.png
    ├── open_loop_id.png
    ├── open_loop_iq.png
    ├── open_loop_if.png
    ├── closed_loop_speed.png
    ├── closed_loop_torque.png
    ├── closed_loop_id.png
    ├── closed_loop_iq.png
    ├── closed_loop_if.png
    ├── closed_loop_inverter_voltage.png
    ├── reversal_speed.png
    ├── reversal_torque.png
    ├── reversal_id.png
    ├── reversal_iq.png
    └── reversal_if.png
```

---

## Captures du modèle Simulink

Les captures des principaux blocs du modèle sont disponibles dans le dossier `screenshots/`.

### Schéma général en boucle ouverte

![Schéma général en boucle ouverte](screenshots/open_loop_main.png)

### Schéma général en boucle fermée

![Schéma général en boucle fermée](screenshots/closed_loop_main.png)

### Bloc de découplage

![Bloc de découplage](screenshots/decoupling_block.png)

### Bloc de transformation de Park inverse

![Bloc de transformation de Park inverse](screenshots/inverse_park_block.png)

### Bloc onduleur

![Bloc onduleur](screenshots/inverter_block.png)

### Bloc MSPS

![Bloc MSPS](screenshots/msps_block.png)

### Bloc de transformation de Park

![Bloc de transformation de Park](screenshots/park_block.png)

### Bloc électrique

![Bloc électrique](screenshots/electrical_block.png)

### Bloc mécanique

![Bloc mécanique](screenshots/mechanical_block.png)

---

## Résultats de simulation

## 1. Simulation en boucle ouverte

La simulation en boucle ouverte permet d’observer le comportement naturel de la machine sans régulation complète.

### Grandeurs analysées

Les grandeurs étudiées sont :

- la vitesse de rotation ;
- le couple électromagnétique ;
- le courant direct `id` ;
- le courant en quadrature `iq` ;
- le courant d’excitation `if` ;
- la tension d’alimentation à la sortie de l’onduleur.

### Résultats

#### Vitesse en boucle ouverte

![Vitesse en boucle ouverte](screenshots/open_loop_speed.png)

#### Couple électromagnétique en boucle ouverte

![Couple électromagnétique en boucle ouverte](screenshots/open_loop_torque.png)

#### Courant direct `id` en boucle ouverte

![Courant id en boucle ouverte](screenshots/open_loop_id.png)

#### Courant en quadrature `iq` en boucle ouverte

![Courant iq en boucle ouverte](screenshots/open_loop_iq.png)

#### Courant d’excitation `if` en boucle ouverte

![Courant if en boucle ouverte](screenshots/open_loop_if.png)

#### Tension de sortie de l’onduleur en boucle ouverte

![Tension de sortie de l’onduleur en boucle ouverte](screenshots/open_loop_inverter_voltage.png)

### Interprétation

En boucle ouverte, la machine fonctionne sans correction automatique des écarts. Les grandeurs électriques et mécaniques évoluent selon la dynamique naturelle du système.

Cette simulation permet de mettre en évidence :

- une réponse moins précise ;
- une sensibilité plus importante aux variations de charge ;
- une dynamique plus difficile à maîtriser ;
- la nécessité d’utiliser une boucle fermée pour améliorer la stabilité et les performances.

---

## 2. Simulation en boucle fermée

La simulation en boucle fermée introduit les régulateurs nécessaires à la commande vectorielle.

### Grandeurs analysées

Les grandeurs étudiées sont :

- la vitesse régulée ;
- le couple électromagnétique ;
- le courant direct régulé `id` ;
- le courant en quadrature régulé `iq` ;
- le courant d’excitation régulé `if` ;
- la tension d’alimentation à la sortie de l’onduleur.

### Résultats

#### Vitesse en boucle fermée

![Vitesse en boucle fermée](screenshots/closed_loop_speed.png)

#### Couple électromagnétique en boucle fermée

![Couple électromagnétique en boucle fermée](screenshots/closed_loop_torque.png)

#### Courant direct `id` en boucle fermée

![Courant id en boucle fermée](screenshots/closed_loop_id.png)

#### Courant en quadrature `iq` en boucle fermée

![Courant iq en boucle fermée](screenshots/closed_loop_iq.png)

#### Courant d’excitation `if` en boucle fermée

![Courant if en boucle fermée](screenshots/closed_loop_if.png)

#### Tension de sortie de l’onduleur en boucle fermée

![Tension de sortie de l’onduleur en boucle fermée](screenshots/closed_loop_inverter_voltage.png)

### Interprétation

En boucle fermée, les régulateurs corrigent les écarts entre les grandeurs mesurées et leurs références.

La commande permet :

- une meilleure précision de la vitesse ;
- une meilleure maîtrise du couple électromagnétique ;
- une régulation plus efficace des courants ;
- une amélioration de la stabilité ;
- une meilleure robustesse face aux perturbations.

Le courant `id` est maintenu autour de sa référence, le courant `iq` intervient principalement dans la production du couple, tandis que le courant `if` est contrôlé par la boucle d’excitation.

---

## 3. Test d’inversion de vitesse avec charge

Un test d’inversion de vitesse est réalisé afin d’évaluer la robustesse de la commande dans un régime transitoire sévère.

### Scénario de test

```text
0 s    : démarrage de la machine à vide
2.5 s  : application d’un couple résistant
5 s    : suppression de la charge et inversion de la vitesse
7.5 s  : réapplication de la charge après inversion
```

### Grandeurs analysées

Les grandeurs étudiées pendant ce test sont :

- la vitesse de rotation ;
- le couple électromagnétique ;
- le courant direct `id` ;
- le courant en quadrature `iq` ;
- le courant d’excitation `if`.

### Résultats

#### Vitesse lors de l’inversion

![Vitesse lors de l’inversion](screenshots/reversal_speed.png)

#### Couple électromagnétique lors de l’inversion

![Couple électromagnétique lors de l’inversion](screenshots/reversal_torque.png)

#### Courant direct `id` lors de l’inversion

![Courant id lors de l’inversion](screenshots/reversal_id.png)

#### Courant en quadrature `iq` lors de l’inversion

![Courant iq lors de l’inversion](screenshots/reversal_iq.png)

#### Courant d’excitation `if` lors de l’inversion

![Courant if lors de l’inversion](screenshots/reversal_if.png)

### Interprétation

Le test d’inversion montre que la commande vectorielle est capable de maintenir la stabilité du système malgré les variations de charge et le changement de sens de rotation.

Les observations principales sont :

- lors de l’application de la charge, le couple électromagnétique augmente afin de compenser le couple résistant ;
- lors de l’inversion, le couple change de signe pour freiner la machine puis l’accélérer dans le sens opposé ;
- la vitesse suit la nouvelle consigne après la phase transitoire ;
- le courant `iq` varie selon la demande de couple ;
- le courant `id` reste globalement régulé autour de sa référence ;
- le courant `if` demeure contrôlé malgré les transitoires ;
- après la remise en charge, le système conserve un comportement stable.

---

## Comparaison entre boucle ouverte et boucle fermée

| Critère | Boucle ouverte | Boucle fermée |
|---|---|---|
| Régulation de la vitesse | Limitée | Améliorée |
| Contrôle du couple | Faible | Meilleur |
| Régulation des courants | Limitée | Améliorée |
| Précision du contrôle | Faible | Bonne |
| Stabilité | Moyenne | Meilleure |
| Robustesse face aux perturbations | Limitée | Plus élevée |
| Maîtrise de la dynamique | Réduite | Plus efficace |

---

## Exécution du projet

1. Ouvrir MATLAB.

2. Exécuter le script des paramètres :

```matlab
run("scripts/msps_parameters.m")
```

3. Ouvrir le modèle Simulink :

```text
model/msps_vector_control_model.slx
```

4. Lancer la simulation.

5. Visualiser les résultats à partir des scopes du modèle ou des captures disponibles dans le dossier `screenshots/`.

---

## Documentation

Le rapport complet du projet est disponible dans :

```text
docs/report.pdf
```

Le rapport présente :

- le contexte de l’étude ;
- la modélisation de la machine synchrone à pôles saillants ;
- l’association avec l’onduleur MLI ;
- la commande vectorielle ;
- les résultats de simulation en boucle ouverte ;
- les résultats de simulation en boucle fermée ;
- le test d’inversion de vitesse avec charge ;
- l’interprétation des résultats obtenus.

---

## Technologies utilisées

- MATLAB
- Simulink

---

## Auteur

**Loubna FERIKH**  
École Nationale Polytechnique  
Département d’Électrotechnique  
Année universitaire **2025–2026**

---

## Remarque

Ce projet est publié dans un objectif **académique et pédagogique**.
