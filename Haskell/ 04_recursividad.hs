-- ============================================
-- CUADERNO HASKELL - 4. Recursividad
-- ============================================

module Recursividad where

quicksort :: (Ord a) => [a] -> [a]
quicksort [] = []
quicksort (x:xs) =
  let smallerSorted = quicksort [a | a <- xs, a <= x]
      biggerSorted  = quicksort [a | a <- xs, a > x]
  in  smallerSorted ++ [x] ++ biggerSorted

ejemplosRecursividad :: IO ()
ejemplosRecursividad = do
  print $ quicksort [3,1,4,1,5,9,2,6]
  print $ quicksort "haskell"