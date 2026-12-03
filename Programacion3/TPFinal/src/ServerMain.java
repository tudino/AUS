import java.io.IOException;

import policom.config.ServerConfig;
import policom.sdk.Server;

public class ServerMain {

    public static void main(String[] args) throws IOException {
    	ServerConfig config = new ServerConfig();
    	config.setPort(5000);
    	config.setPersistenceEnabled(true);
    	   
        Server server = new Server(config);

        try {
            server.start();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}