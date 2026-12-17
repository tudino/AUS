data Expresion = Const Int
               | Suma Expresion Expresion
               | Multiplicacion Expresion Expresion


contarConstantes :: Expresion -> Int
contarConstantes (Const n) = 1
contarConstantes (Suma e1 e2) = contarConstantes e1 + contarConstantes e2
-- contarConstantes (Multiplicacion e1 e2) = contarConstantes e1 + contarConstantes e2

resultado = contarConstantes (Suma (Const 3) (Multiplicacion (Const 4) (Const 5)))