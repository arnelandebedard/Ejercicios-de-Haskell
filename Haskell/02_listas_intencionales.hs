-- ============================================
-- CUADERNO HASKELL - 2. Listas Intencionales
-- ============================================

module ListasIntencionales where

ejemplosIntencionales :: IO ()
ejemplosIntencionales = do
  -- List comprehensions
  print [x*2 | x <- [1..10]]
  print [x*2 | x <- [1..10], x*2 >= 12]
  print [ x | x <- [50..100], x `mod` 7 == 3]