import policom.sdk.Client;
import policom.sdk.KeyValueClient;

public class Client_2 {

    public static void main(String[] args) throws Exception {
        Client client = new Client("localhost", 5000);

        System.out.println("Conectando cliente 2");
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

        System.out.println("El cliente 2 se ha desconectado");
    }
}