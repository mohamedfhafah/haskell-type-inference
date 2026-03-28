-- Mon premier programme Haskell
salutation :: String
salutation = "Bonjour , Haskell ! "
double :: Int -> Int
double x = x * 2
main :: IO ()
main = do
  putStrLn salutation
  print (double 5)
