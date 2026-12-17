import Parsing

import Data.Char
import Control.Monad
import Control.Applicative hiding (many)


--------------------
-- Ejercicio 1
-- parse (trans nat) "1"
--------------------
trans :: Parser a -> Parser a
trans p = 
    do
        char '('
        e <- p
        char ')'
        return e
    <|>
    do
        e <- p
        return e


--------------------
-- Ejercicio 2
-- linspace (start, end, n)        --> n = total_elem
-- [start, _ , _ , _ , ... , end]
-- delta = (end - start) / n - 1
--------------------

linspace :: Int -> Int -> Int -> [Double]
linspace _ _ 0 = []
linspace start _ 1 = [fromIntegral start]
linspace start end n =
    let s = fromIntegral start
        e = fromIntegral end
        delta = (e - s) / fromIntegral (n - 1)
    in [s + delta * fromIntegral j | j <- [0..(n-1)]]


ls :: Parser [Double]
ls = 
    do
        symbol "linspace"
        char '('
        start <- nat
        char ','
        end <- nat
        char ','
        n <- nat
        char ')'
        return (linspace start end n)


--------------------
-- Ejercicio 3
-- parse listh "[1,'a',25,'3']"
--------------------
data Element = Integer Int | Character Char deriving Show

element :: Parser Element
element =
    do
        d <- int
        return (Integer d)
    <|>
    do
        char '\''
        c <- alphanum
        char '\''
        return (Character c)
    
elements :: Parser [Element]
elements =
    do
        x <- element
        xs <- moreElements
        return (x : xs)
    <|>
    return []

moreElements :: Parser [Element]
moreElements =
    do
        char ','
        elements
    <|>
    return []

listh :: Parser [Element]
listh = 
    do
        char '['
        xs <- elements
        char ']'
        return xs


--------------------
-- Ejercicio 4
-- expr → term (’+’ expr | ’-’ expr | emptyS)
-- term → factor (’*’ term | ’/’ term | emptyS)
-- factor → nat 
--------------------

data Expr = Num Int | BinOp Op Expr Expr deriving Show
data Op = Add | Mul | Res | Div deriving Show

factor =
        do
            n <- nat
            return (Num n)
        <|>
        do
            char '('
            e <- expr
            char ')'
            return e

term = 
    do
        n <- factor
        char '*'
        t <- term
        return (BinOp Mul n t)
    <|>
    do
        n <- factor
        char '/'
        t <- term
        return (BinOp Div n t)
    <|>
    factor
        
expr = 
    do
        t <- term
        char '+'
        e <- expr
        return (BinOp Add t e)
    <|>
    do
        t <- term
        char '-'
        e <- expr
        return (BinOp Res t e)
    <|>
    term


-- Ejercicio 5. 
-- Eliminar recursion izquierda e implementar el parser para la gramatica resultante.
--
-- expr → expr (’+’ term |’-’ term ) |term
-- term → term (’*’ factor |’/’ factor ) |factor
-- factor → digit |’(’ expr ’)’
-- digit → ’0’ |’1’ |’2’ |...|’9’

-- Elimino recursion a izquierda y modifico la expresion de los operadores
-- expr  -> term expr'
-- expr' -> '+' term expr'| '-' term expr' | e
-- term  -> factor term'
-- term' -> e | ('*' factor | '/' factor) term'
-- factor -> digit | '(' expr ')'
-- digit -> '0' | '1' | '2' | ... | '9'

expr5 :: Parser Expr
expr5 = 
        do 
            t <- term5
            e' <- expr'
            return (e' t)

expr' :: Parser (Expr -> Expr)
expr' = 
        do 
            token (char '+')
            t <- term5
            e' <- expr'
            return (e'.(\x -> (BinOp Add x t)))
        <|>
        do 
            token (char '-')
            t <- term5
            e' <- expr'
            return (e'.(\x -> (BinOp Res x t)))
        <|> return id

term5 :: Parser Expr
term5 = 
        do 
            f <- factor5
            t' <- term'
            return (t' f)

term' :: Parser (Expr -> Expr)
term' = 
        do 
            token (char '*')
            f <- factor5
            t' <- term'
            return (t'.(\x -> (BinOp Mul x f)))
        <|>
        do 
            token (char '/')
            f <- factor5
            t' <- term'
            return (t'.(\x -> (BinOp Div x f)))
        <|> return id

factor5 :: Parser Expr
factor5 = 
        do 
            d <- nat
            return (Num d)
        <|> 
        do 
            char '('
            e <- expr5
            char ')'
            return e