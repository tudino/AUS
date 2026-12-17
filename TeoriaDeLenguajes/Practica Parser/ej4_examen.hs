import Parsing

import Data.Char
import Control.Monad
import Control.Applicative hiding (many)

{-- 

T -> P . T  |  P
P -> inc  |  dbl  |  add num  |  (T)

--}

trans :: Parser (Int -> Int)
trans = 
    do
        space
        t1 <- trans1
        space
        char '.'
        space
        t2 <- trans
        space
        return (t1 . t2)
    <|>
    trans1

trans1 :: Parser (Int -> Int)
trans1 =
    do
        space
        symbol "inc"
        space
        return (\x -> x + 1)
    <|> 
    do
        space
        symbol "dbl"
        space
        return (\x -> x * 2)
    <|> 
    do
        space
        symbol "add"
        space
        n <- nat
        return (\x -> x + n)
    <|> 
    do
        space
        char '('
        space
        t <- trans
        space
        char ')'
        return t
    

aplicar :: String -> Int -> Maybe Int
aplicar xs n = case parse trans xs of
                    [(f , "")] -> Just (f n)
                    _ -> Nothing