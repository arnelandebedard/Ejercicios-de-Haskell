-- ============================================
-- CUADERNO HASKELL - 1. Listas
-- ============================================

module Listas where

-- Funciones básicas de listas
ejemplosListas :: IO ()
ejemplosListas = do
  -- head, tail, last, init
  print $ head [5,4,3,2,1]       -- 5
  print $ tail [5,4,3,2,1]       -- [4,3,2,1]
  print $ last [5,4,3,2,1]       -- 1
  print $ init [5,4,3,2,1]       -- [5,4,3,2]

  -- length, null, reverse
  print $ length [5,4,3,2,1]     -- 5
  print $ null [1,2,3]           -- False
  print $ null []                -- True
  print $ reverse [5,4,3,2,1]   -- [1,2,3,4,5]

  -- take, drop
  print $ take 3 [5,4,3,2,1]    -- [5,4,3]
  print $ take 1 [3,9,3]        -- [3]
  print $ take 5 [1,2]          -- [1,2]
  print $ take 0 [6,6,6]        -- []
  print $ drop 3 [8,4,2,1,5,6]  -- [1,5,6]
  print $ drop 0 [1,2,3,4]      -- [1,2,3,4]
  print $ drop 100 [1,2,3,4]    -- []

  -- minimum, maximum, sum, product
  print $ minimum [8,4,2,1,5,6] -- 1
  print $ maximum [1,9,2,3,4]   -- 9
  print $ sum [1,2,3,4,5]       -- 15
  print $ product [6,2,1,2]     -- 24
  print $ product [1,2,5,6,7,9,2,0] -- 0

  -- elem
  print $ 4 `elem` [3,4,5,6]   -- True
  print $ 10 `elem` [3,4,5,6]  -- False

  -- Rangos
  print [1..20]
  print ['a'..'z']
  print ['K'..'Z']
  print [2,4..20]
  print [3,6..20]
  print [1,3..20]
  print [20,19..1]
  print $ take 13 [13,26..]
  print $ take 10 (cycle [1,2,3])
  print $ take 12 (cycle "LOL ")
  print $ take 10 (repeat 5)
  print $ replicate 3 10