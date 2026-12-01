import Data.Map (Map)
import Data.Map qualified as M
import Data.List (sortOn)

occur :: [Int] -> Map Int Int
occur = foldr (M.alter inc) M.empty
  where inc Nothing = Just 1
        inc (Just n) = Just $ n + 1

main = do
  -- numbers <- occur . map read . lines <$> readFile "test"
  numbers <- occur . map read . lines <$> readFile "input"
  print $ foldr1 (*) $ map fst $ take 3 $ sortOn (negate . snd) $ M.toList numbers
  print $ foldr1 (*) $ map fst $ take 3 $ sortOn snd $ M.toList numbers
