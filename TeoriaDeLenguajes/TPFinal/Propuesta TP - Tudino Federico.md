AUS - Teoria de Lenguajes | Tudino Federico

Voy a extender el lenguaje con:

boolexp ::= ... | boolexp '<o>' boolexp

comm ::= ... 
        | 'unless' '(' boolexp ')' '{' comm '}'
        | 'transaction' '{' comm '}'


Operador:
El operador `<o>` representa la operación lógica Xor.


Azucar sintactico:
El comando `unless` permite ejecutar una sentencia cuando la expresión booleana evaluada es falsa. 
Es equivalente a utilizar un `if` con la condición negada `if not (x == 10) then ...`

unless (x == 10) {
    y = 5;
}


Comando:
El comando `transaction` permite ejecutar un bloque de instrucciones de manera atómica.
Si todas las instrucciones finalizan correctamente, se conservan los cambios realizados en el estado.
Si ocurre un error durante la ejecución, se restaura el estado que existía antes de iniciar la transacción.

x = 0;
y = 0;

transaction {
  x = 10;
  z = x / y;     // division por zero, falla, descarta el estado
} 

transaction {
  x = 10;
  y = 5;
  z = x / y;    // sin fallos, actualiza el estado
} 



Comentarios de retroalimentación	
- Solo que el azúcar sintáctico debe ser un if sin else 




