import Data.List (transpose)

rows :: Int -> [a] -> [[a]]
rows _ [] = []
rows n xs = [row] ++ rows n rest
  where (row, rest) = splitAt n xs

valid :: Int -> [Char] -> Bool
valid n = all ((/= '!') . foldr f '?') . transpose . rows n
  where f x '?' = x
        f '?' x = x
        f x y = if x == y then x else '!'

minValid :: [Char] -> Int
minValid = f 1
  where
    f n barcode = if valid n barcode then n else f (n + 1) barcode

main = do
  barcodes <- lines <$> readFile "input"
  print $ sum $ map minValid barcodes
  print $ minValid $ concat barcodes
