# AUS - Taller de Programacion III

## Trabajo Practico Final

**Nombre del proyecto:** policom

**Descripcion:** policom es una libreria (o bien un SDK) para crear y administrar un pequeño sistema de mensajeria al estilo de redis o mqtt, donde multiples clientes pueden conectarse simultaneamente y hacer uso de sus funciones basicas. La libreria ofrece dos características:
- **GET/SET** del tipo clave-valor. Almacena temporalmente un Map en memoria indexado por Clave. Tambien se puede habilitar la opcion de persistencia que almacena el map en disco.
- **PUB/SUB** con topicos, donde todo lo que se publica en un topico es recibido por los suscriptores y consumido al instante.

Estas dos funciones trabajan unicamente con cadenas de caracteres, es decir, datos de tipo **String**. 


## Sobre el proyecto

El codigo fuente esta dividido en tres packages:
- **(default package):** contiene una implementacion basica de prueba del uso de la libreria.
- **policom:** contiene la libreria en cuestion y se encuentra dividida en paquetes respetando las responsabilidades de cada modulo.
- **policom_cli:** es una aplicacion de consola muy simple desarrollada a partir de policom. Es un apoyo para las pruebas.


## Primeros pasos con policom

- Habilitar la persistencia y tiempo de vida de cada par clave-valor, modificando los campos del objeto `ServerConfig`
```java
   ServerConfig config = new ServerConfig();
   config.setPort(5000);
   config.setPersistenceEnabled(true);
   config.setKeyValueTTL(300); // en segundos
```

- Crear y levantar el broker server
```java
    public static void main(String[] args) throws IOException {
        
        Server server = new Server(new ServerConfig(5000));

        try {
            server.start();
        } catch (Exception e) {
            e.printStackTrace();
        }

    }
```

- Conectar un cliente
```java
    Client client = new Client("localhost", 5000);
    client.connect();
```

- Uso del GET/SET
```java
    Client client = new Client("localhost", 5000);
    client.connect();
    
    KeyValueClient kv = client.getKeyValueClient();
    kv.set("uno", "1")
    kv.set("dos", "2")
    
    kv.get("uno") // "1"
    kv.get("dos") // "2"
    kv.get("tres") // null
```

- Uso del PUB/SUB
```java
    Client client = new Client("localhost", 5000);

    client.connect();

    // Suscribir a un topico
    client.getSubscriber().subscribe("topico1", message ->
        System.out.println("Message received: " + message)
    );

    // Publicar en un topico
    client.getPublisher().publish("topico1", "Publicando en topico1");

    while (client.isConnected()) {
        // mantiene la conexion para recibir mensajes
    }

    System.out.println("El cliente se ha desconectado");
```



## policom-cli

Es una aplicacion de consola cliente que se conecta a un broker server de policom y expone sus dos funcionalidades basicas:

```sh
SET hola chau
OK

GET hola
chau


SUB topico1
Subscribed to topico1


PUB topico1 buen dia
Published
buen dia
```