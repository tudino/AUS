import Parsing

import Data.Char
import Control.Monad
import Control.Applicative hiding (many)


type Dia = Int
type Mes = Int
type Anio = Int
data Fecha = F Dia Mes Anio deriving Show


fechaParser :: Parser Fecha
fechaParser = 
    do
        dd <- unODosDigitos
        token (char '/')
        mm <- unODosDigitos
        token (char '/')
        yyyy <- cuatroDigitos
        return (F dd mm yyyy)


unODosDigitos :: Parser Int
unODosDigitos = 
    do
        d1 <- digit
        d2 <- digit
        return (read [d1, d2])
    <|>
    do
        d1 <- digit
        return (read [d1])
    <|>
    failure

cuatroDigitos :: Parser Int
cuatroDigitos = 
    do
        d1 <- digit
        d2 <- digit
        d3 <- digit
        d4 <- digit
        return (read [d1, d2, d3, d4])
    <|>
    failure