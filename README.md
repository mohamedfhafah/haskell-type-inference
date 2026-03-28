# TP0 Exercices Haskell – Notes de correction

## Pourquoi les corrections de l'exercice 6 sont nécessaires
- **Respect des conventions d'identifiants** : En Haskell, un nom qui commence par une majuscule est interprété comme un constructeur de type ou de données. Utiliser `A`, `B`, `C` pour des valeurs simples provoque donc de la confusion et peut générer des erreurs lorsque l'on souhaite réellement définir des constructeurs.
- **Sensibilité à la casse** : `moyenne X Y = (x + y) / 2` échouait parce que `X` et `Y` ne sont pas les mêmes identifiants que `x` et `y`. Haskell considère qu'ils sont distincts, ce qui laisse `x` et `y` non définis.
- **Portée des variables** : Les équations doivent introduire explicitement les paramètres qu'elles utilisent. Dans `distance = sqrt (x ^ 2 + y ^ 2)`, les variables `x` et `y` n'étaient jamais déclarées.
- **Lexique valide** : `FUNCTION2`, `func 3`, `list - elements` ne respectaient pas la syntaxe. `FUNCTION2` en majuscules ressemble à un constructeur, `func 3` est interprété comme `func` appliqué à `3`, et `list - elements` soustrait littéralement `elements` de `list`. Des identifiants en minuscules sans espaces ni opérateurs permettent à GHC de comprendre les intentions.
- **Clarté pour le compilateur et les outils** : En suivant ces conventions, le compilateur peut attribuer correctement les types, et les outils comme HLS fournissent une assistance fiable (coloration, complétion, diagnostics).

## Exercice 7 – Exploration du Prelude
- **cycle** — type affiché par `:t cycle` : `cycle :: GHC.Stack.Types.HasCallStack => [a] -> [a]`. Exemple : `take 6 (cycle "ab")` renvoie `"ababab"`.  
  Permet de répéter une liste indéfiniment, pratique pour générer des motifs ou simuler un flux circulaire.
- **iterate** — `:t iterate` donne `iterate :: (a -> a) -> a -> [a]`. Exemple : `take 5 (iterate (*2) 1)` produit `[1,2,4,8,16]`.  
  Construit une suite en appliquant à répétition une fonction à une valeur initiale.
- **scanl** — `:t scanl` affiche `scanl :: (b -> a -> b) -> b -> [a] -> [b]`. Exemple : `scanl (+) 0 [1,3,5]` renvoie `[0,1,4,9]`.  
  Similaire à `foldl`, mais renvoie chaque agrégat partiel, utile pour suivre l’évolution d’un calcul.
- **unlines** — `:t unlines` retourne `unlines :: [String] -> String`. Exemple : `unlines ["foo","bar"]` donne `"foo\nbar\n"`.  
  Assemble une liste de chaînes en ajoutant un saut de ligne après chacune (idéal pour la sortie texte).
- **either** — `:t either` affiche `either :: (a -> c) -> (b -> c) -> Either a b -> c`. Exemple : `either show (show . length) (Right "abc")` renvoie `"3"`, et `either show (show . length) (Left 42)` renvoie `"42"`.  
  Évite les branches `case` explicites en appliquant la fonction adaptée selon que l’on obtient `Left` ou `Right`.

## Exercice 8 – Calculatrice simple
- Lance GHCi sur le fichier : `ghci calculatrice.hs`
- **Fonctions arithmétiques**
  - `addition 2 3` → `5.0`
  - `soustraction 10 4` → `6.0`
  - `multiplication 3 5` → `15.0`
  - `division 10 2` → `5.0` (déclenche une erreur si le second argument vaut `0`)
- **Fonctions mathématiques**
  - `puissance 2 3` → `8.0`
  - `puissance 2 (-2)` → `0.25`
  - `racine 25` → `5.0` (erreur si argument négatif)
  - `factorielle 5` → `120` (erreur si argument négatif)
- **Fonctions sur listes**
  - `moyenne [1,2,3,4]` → `2.5` (erreur sur liste vide)
  - `maximum_liste [1,9,3]` → `9.0`
  - `minimum_liste [1,9,3]` → `1.0`
Ces tests couvrent les principales branches : résultats classiques, puissances négatives, contrôles d’erreurs et agrégations de listes.
