import policom.sdk.Client;
import policom.sdk.KeyValueClient;

public class Client_1 {

    public static void main(String[] args) throws Exception {
        Client client = new Client("localhost", 5000);
        
        System.out.println("Conectando cliente 1");
        client.connect();

        KeyValueClient kv = client.getKeyValueClient();
        kv.set("uno", "1");
        kv.set("dos", "2");
        kv.set("tres", "3");
        
        System.out.println("Desconectando client 1");
        client.disconnect();
    }
}