import Parsing

import Data.Char
import Control.Monad
import Control.Applicative hiding (many)

-- Ejercicio 1
trans :: Parser a -> Parser a
trans p = do char '('
             t <- p
             char ')'
             return t
            <|> p

-- Ejercicio 2
withQuotes :: Parser a -> Parser a
withQuotes p = 
                do 
                    char '\''
                    r <- p
                    char '\''
                    return r
                <|> 
                do 
                    char '"'
                    r <- p
                    do char '"'
                    return r
                <|> 
                p
                
-- Ejercicio 3
sepList :: Parser a -> [Parser sep] -> Parser [a]
sepList p [] = failure
sepList p (s:ss) =
    P (\input ->
        case [xs | (xs, rest) <- parse (sepBy p s) input, null rest] of
            (xs:_) -> [(xs, "")]
            []     -> parse (sepList p ss) input
    )
                    

-- Ejercicio 4
data Tuple = Single Int | Pair Tuple Tuple deriving Show
nestedTuple :: Parser Tuple 
nestedTuple = 
    do
        char '('
        a <- tuplePair
        char ','
        b <- tuplePair
        char ')'
        return (Pair a b)

tuplePair :: Parser Tuple
tuplePair =
    do
        n <- nat
        return (Single n)
    <|>
    nestedTuple