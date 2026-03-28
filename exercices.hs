-- Fonctions arithmetiques de base
carre :: Int -> Int
carre x = x * x

cube :: Int -> Int
cube x = x * x * x

-- Fonction sur les listes
longueur :: [a] -> Int
longueur [] = 0
longueur (_ : xs) = 1 + longueur xs

-- Fonction somme des elements d'une liste
somme :: [ Int ] -> Int
somme [] = 0
somme ( x : xs ) = x + somme xs

-- Fonctions simples pour l'exercice 5
f :: Int -> Int
f x = x + 1

g :: Int -> Int -> Int
g x y = x * y

h :: Int -> Int
h x = x - 1

f2 :: Int -> Int -> Int
f2 x y = x + y

-- Expressions converties
expression1 :: Int -> Int
expression1 x = f x

expression2 :: Int -> Int -> Int
expression2 x y = g x y

expression3 :: Int -> Int
expression3 x = h (f x)

g1 :: Int -> Int
g1 y = y * 3

expression4 :: Int -> Int -> Int
expression4 x y = f x * g1 y

expression5 :: Int -> Int -> Int
expression5 x y = f2 (g1 x) (h y)

expression6 :: Floating a => a
expression6 = sin (pi / 2)

expression7 :: Ord a => a -> a -> a -> a
expression7 a b c = max a (min b c)

-- Exercice 6 - corrections
-- Les noms de fonctions/valeurs doivent commencer en minuscule pour ne pas etre confondus avec des constructeurs.
-- Les arguments doivent etre declares et utilises avec la meme casse, sinon GHC ne les reconnait pas.
a :: Int
a = 10

b :: Int
b = 20

c :: Int
c = 30

moyenne :: Fractional a => a -> a -> a
moyenne x y = (x + y) / 2

distance :: Floating a => a -> a -> a
distance x y = sqrt (x ^ 2 + y ^ 2)

-- Version respecteuse des conventions de nommage et du layout
function1 :: Num a => a -> a
function1 x = x + 1

function2 :: Num a => a -> a
function2 y = y * 2

func3 :: Num a => a -> a
func3 z = z ^ 2

listElements :: [Int]
listElements = [1, 2, 3]

