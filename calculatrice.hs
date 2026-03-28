-- Calculatrice simple pour l'exercice 8

-- Fonctions arithmetiques de base
addition :: Double -> Double -> Double
addition x y = x + y

soustraction :: Double -> Double -> Double
soustraction x y = x - y

multiplication :: Double -> Double -> Double
multiplication x y = x * y

division :: Double -> Double -> Double
division _ 0 = error "Division par zero"
division x y = x / y

-- Fonctions mathematiques
puissance :: Double -> Int -> Double
puissance _ 0 = 1
puissance x n
  | n > 0 = x * puissance x (n - 1)
  | otherwise = 1 / puissance x (-n)

racine :: Double -> Double
racine x
  | x < 0 = error "Racine definie uniquement pour les nombres non-negatifs"
  | otherwise = sqrt x

factorielle :: Int -> Int
factorielle n
  | n < 0 = error "Factorielle definie uniquement pour les entiers positifs"
  | n == 0 = 1
  | otherwise = n * factorielle (n - 1)

-- Fonctions sur les listes de nombres
moyenne :: [Double] -> Double
moyenne [] = error "Moyenne indefinie pour une liste vide"
moyenne xs = somme / count
  where
    somme = sum xs
    count = fromIntegral (length xs)

maximum_liste :: [Double] -> Double
maximum_liste [] = error "Maximum indefini pour une liste vide"
maximum_liste xs = maximum xs

minimum_liste :: [Double] -> Double
minimum_liste [] = error "Minimum indefini pour une liste vide"
minimum_liste xs = minimum xs
