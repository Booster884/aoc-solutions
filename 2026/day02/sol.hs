import Data.List qualified as L
import Data.Map (Map)
import Data.Map qualified as M
import Data.Ord (comparing)

newTape = cycle "roygbv"

untilNext :: Char -> [Char] -> (Int, [Char])
untilNext c s@(x : xs) | c == x = (1, s)
untilNext c (_ : xs) = (\(x, y) -> (succ x, y)) $ untilNext c xs

travelDist :: [Char] -> [Char] -> Int
travelDist tape =
  fst
    . foldl'
      (\(d, s) c -> let (d', t') = untilNext c (tail s) in (d + d', t'))
      (0, tape)

part1 :: [Char] -> Int
part1 = travelDist newTape

occur :: (Ord a) => [a] -> Map a Int
occur = foldr (M.alter (Just . maybe 1 succ)) M.empty

part2 :: [Char] -> Int
part2 prog = f (occur prog) newTape
  where
    bestMove tape opts = L.maximumBy (comparing snd) [(c, travelDist tape [c]) | c <- opts]
    f freq tape | M.size freq == 0 = 0
    f freq tape = d + (freq M.! bestC - 1) * 6 + f (M.delete bestC freq) (drop d tape)
      where
        (bestC, d) = bestMove tape $ map fst $ M.toList freq

main = do
  line <- head . lines <$> readFile "input"
  print $ part1 "obbvb"
  print $ part1 "roygbv"
  print $ part1 "vbgyor"
  print $ part1 "vvvvvv"
  print $ part1 line
  putStr "\n"
  print $ part2 "rybryb"
  print $ part2 "vrvbvg"
  print $ part2 "groovyyoyo"
  print $ part2 "roygbvroygbvroygbv"
  print $ part2 line
