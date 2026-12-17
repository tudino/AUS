-- EN AST
data BoolExp = BTrue
             | BFalse
             | Eq IntExp IntExp
             | Lt IntExp IntExp
             | Gt IntExp IntExp
             | And BoolExp BoolExp
             | Or BoolExp BoolExp
             | Xor BoolExp BoolExp
             | Not BoolExp
 deriving Show

data Comm = Skip
          | Let Variable IntExp
          | Seq Comm Comm
          | Cond BoolExp Comm Comm
          | Repeat Comm BoolExp
          | Transaction Comm
 deriving (Show,Eq)

-- EN Parser
reservedNames = ["true","false","skip","if",
                "then","else","end",
                "while","do", "repeat",
                "unless", "transaction"]
reservedOpNames = [  "+"
                    , "-"
                    , "*"
                    , "/"
                    , "<"
                    , ">"
                    , "&"
                    , "|"
                    , "="
                    , ";"
                    , "~"
                    , ":="
                    , "<o>"
                    ]

boolexp2 = chainl1 boolexp3 (try (do reservedOp lis "&"
                                     return And))
                            <|> (try (do reservedOp lis "<o>"
                                     return Xor))


-- EN Eval1
evalBoolExp (Xor exp1 exp2) estado =  let valor1 = evalBoolExp exp1 estado
                                          valor2 = evalBoolExp exp2 estado
                                      in valor1 != valor2

comm2 = <|> try (do reserved lis "transaction"
                    case1 <- comm
                    reserved lis "end"
                    return (Transaction case1))
        <|> try (do reserved lis "unless"
                    cond <- boolexp
                    reserved lis "then"
                    case1 <- comm
                    reserved lis "end"
                    return (Cond cond Skip case1))
