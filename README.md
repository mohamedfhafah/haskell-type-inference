# Exercices Haskell

Petit dépôt de TP Haskell regroupant des exercices de prise en main du langage, des notes de correction, et une mini-calculatrice interactive.

## Fichiers principaux

- `premier_test.hs` : premiers essais de syntaxe et fonctions simples
- `exercices.hs` : exercices de base sur les types, fonctions et listes
- `calculatrice.hs` : mini-calculatrice avec opérations arithmétiques et fonctions sur listes

## Prérequis

- GHC / GHCi

## Lancer les exercices

Ouvrir un fichier dans GHCi :

```bash
ghci calculatrice.hs
```

Ou exécuter directement un script :

```bash
runghc premier_test.hs
runghc exercices.hs
```

## Validation rapide

Dans GHCi, tester quelques fonctions de `calculatrice.hs` :

```haskell
addition 2 3
division 10 2
moyenne [1,2,3,4]
factorielle 5
```

## Notes de correction

Les corrections rappellent surtout les points suivants :

- les identifiants de fonctions doivent commencer en minuscule
- Haskell est sensible à la casse
- les variables utilisées dans une équation doivent être explicitement liées
- les noms contenant espaces ou opérateurs ne sont pas des identifiants valides

## Objectif pédagogique

Le dépôt sert de base de travail pour comprendre :

- la syntaxe fonctionnelle de Haskell
- les types et le Prelude
- les erreurs courantes d'identifiants et de portée
- la manipulation de listes et les fonctions numériques de base
