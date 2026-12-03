import Data.List qualified as L
import Data.Map (Map)
import Data.Map qualified as M
import Data.Set (Set)
import Data.Set qualified as S

type Point = (Int, Int)

instance Num Point where
  (x0, y0) + (x1, y1) = (x0 + x1, y0 + y1)
  (x0, y0) * (x1, y1) = (x0 * x1, y0 * y1)
  abs (x, y) = (abs x, abs y)
  signum (x, y) = (signum x, signum y)
  fromInteger x = (fromInteger x, fromInteger x)
  negate (x, y) = (negate x, negate y)

gridToPoints :: [[Char]] -> (Set Point, Point)
gridToPoints grid = (S.fromList [(r, c) | r <- [0 .. width - 1], c <- [0 .. height - 1], grid !! r !! c == '#'], (width, height))
  where
    width = length grid
    height = length $ head grid

nSquaresAt :: Set Point -> Int -> Point -> Int
nSquaresAt grid maxS (x, y) = length $ filter (\n -> S.fromList [(x + n, y), (x, y + n), (x + n, y + n)] `S.isSubsetOf` grid) [1 .. maxS]

part1 :: [[Char]] -> Int
part1 grid = sum [nSquaresAt ps (max w h) p | p <- S.toList ps]
  where
    (ps, (w, h)) = gridToPoints grid

isSquare :: Set Point -> Point -> Point -> Bool
isSquare grid p0 p1 = (p0 + r) `S.member` grid && (p1 + r) `S.member` grid
  where
    (dx, dy) = p1 - p0
    r = (dy, -dx)

part2 :: [[Char]] -> Int
part2 grid = foldr (\(p0, p1) -> if isSquare ps p0 p1 then (+ 1) else id) 0 [(p0, p1) | p0 <- S.toList ps, p1 <- S.toList ps, isEdge p0 p1]
  where
    (ps, (w, h)) = gridToPoints grid
    isEdge p0 p1 = let (dx, dy) = p1 - p0 in dx > 0 && dy >= 0

main = do
  line <- lines <$> readFile "input"
  print $ part1 line
  print $ part2 line
