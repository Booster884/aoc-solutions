import Data.Char (isDigit)
import Data.List (nub)
import Data.Set (Set)
import Data.Set qualified as S
import Text.ParserCombinators.ReadP

data Button
  = Backspace
  | Octal
  | Append Int
  | Multiply Int
  | Divide Int
  | Replace Int Int
  deriving (Show)

intP :: ReadP Int
intP = read <$> munch1 isDigit

buttonP :: ReadP Button
buttonP = do
  char '['
  button <-
    (const Backspace <$> string "bksp")
      <++ (const Octal <$> string "oct")
      <++ (char '*' *> (Multiply <$> intP))
      <++ (char '/' *> (Divide <$> intP))
      <++ (Replace <$> intP <*> (string "->" *> intP))
      <++ (Append <$> intP)
  char ']'
  pure button

parse :: ReadP [Button]
parse = sepBy1 buttonP $ char ' '

octal :: Int -> String
octal 0 = "0"
octal n = f n
  where
    f 0 = ""
    f x = f (x `div` 8) ++ show (x `mod` 8)

eval :: Int -> Button -> Int
eval x Backspace = x `div` 10
eval x Octal = read $ octal x
eval x (Append y) = x * 10 + y
eval x (Multiply y) = x * y
eval x (Divide y) = x `div` y
eval x (Replace a b) = read $ map (\y -> if read (y : "") == a then head $ show b else y) $ show x

eval' x button = if y >= 10000 then x else y
  where
    y = eval x button

findLenN :: Int -> [Button] -> [Int]
findLenN 1 buttons = nub $ map (eval 0) buttons
findLenN n buttons = nub $ concatMap (\x -> map (eval x) buttons) (findLenN (n - 1) buttons)

findAll :: [Button] -> Set Int -> Set Int -> Set Int
findAll buttons seen xs =
  new
    `S.union` if not $ S.null toTry
      then findAll buttons (seen `S.union` xs) toTry
      else S.empty
  where
    new = S.fromList [eval' x button | x <- S.toList xs, button <- buttons]
    toTry = (new `S.difference` seen)

main = do
  buttons <- fst . last . readP_to_S parse <$> readFile "input"
  print $ sum $ findLenN 3 buttons
  print $ sum $ findAll buttons S.empty $ S.singleton 0
