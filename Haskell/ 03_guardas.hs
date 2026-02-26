-- ============================================
-- CUADERNO HASKELL - 3. Guardas, Where y Let
-- ============================================

module Guardas where

-- Guardas con where
bmiTell :: Double -> Double -> String
bmiTell weight height
  | bmi <= 18.5 = "You're underweight!"
  | bmi <= 25.0 = "You're normal weight!"
  | bmi <= 30.0 = "You're overweight!"
  | otherwise   = "You're obese!"
  where bmi = weight / height ^ 2

-- Iniciales con where y pattern matching
initials :: String -> String -> String
initials firstname lastname = [f] ++ ". " ++ [l] ++ ". "
  where (f:_) = firstname
        (l:_) = lastname

-- Let in (expresión local)
cylinderArea :: Double -> Double -> Double
cylinderArea r h =
  let sideArea = 2 * pi * r * h
      topArea  = pi * r ^ 2
  in  sideArea + 2 * topArea

letEjemplo :: Double
letEjemplo = 4 * (let a = 9 in a + 1)

ejemplosGuardas :: IO ()
ejemplosGuardas = do
  putStrLn $ bmiTell 50 1.70
  putStrLn $ bmiTell 80 1.70
  putStrLn $ bmiTell 100 1.70
  putStrLn $ initials "John" "Doe"
  print $ cylinderArea 2 5
  print letEjemplo