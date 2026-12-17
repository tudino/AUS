import System.IO

echo :: IO ()
echo    = do
            xs <- getLine
            if xs == "exit" then return ()
                            else do putStrLn xs
                                    echo


main :: IO ()
main    = do
            putStrLn "Para salir escriba `exit`"
            echo
            