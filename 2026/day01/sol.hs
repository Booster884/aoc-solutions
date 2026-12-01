import Data.Map (Map)
import Data.Map qualified as M
import Data.List (sortOn)

occur :: [Int] -> Map Int Int
occur = foldr (M.alter (Just . maybe 0 succ)) M.empty

main = do
  -- numbers <- M.toList occur . map read . lines <$> readFile "test"
  numbers <- M.toList . occur . map read . lines <$> readFile "input"
  print $ product $ map fst $ take 3 $ sortOn (negate . snd) $ numbers
  print $ product $ map fst $ take 3 $ sortOn snd $ numbers
