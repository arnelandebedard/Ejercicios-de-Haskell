-- ============================================
-- CUADERNO HASKELL - 5. Tipo de Dato
-- ============================================

module Main where

import Data.List (nub)

data LogEntry = LogEntry
  { ip   :: String
  , path :: String
  , code :: Int
  } deriving (Show)

parseLog :: String -> LogEntry
parseLog line =
  let parts = words line
  in LogEntry (parts !! 0) (parts !! 1) (read (parts !! 2))

analyzeLogs :: [LogEntry] -> (Int, Int, [String])
analyzeLogs logs = (totalRequests, errorCount, uniqueIPs)
  where
    totalRequests = length logs
    errorCount    = length (filter (\log -> code log >= 400) logs)
    uniqueIPs     = nub (map ip logs)

rawLogs :: [String]
rawLogs =
  [ "192.168.1.1 /index.html 200"
  , "10.0.0.5 /about 200"
  , "192.168.1.1 /admin 404"
  , "172.16.0.2 /api/data 500"
  , "10.0.0.5 /index.html 200"
  ]

main :: IO ()
main = do
  let logs = map parseLog rawLogs
  let (total, errors, ips) = analyzeLogs logs
  putStrLn $ "Total Peticiones: " ++ show total
  putStrLn $ "Errores: "          ++ show errors
  putStrLn $ "IPs Únicas: "       ++ show ips