package policom_cli;

import java.io.IOException;
import java.util.Scanner;

import policom.sdk.Client;

public class Main {

    public static void main(String[] args) {
        String host = "localhost";
        int port = 5000;

        if (args.length == 2 && args[0].equals("-p")) {
            try {
                port = Integer.parseInt(args[1]);
            } catch (NumberFormatException e) {
                System.out.println("Invalid port");
                return;
            }
        }

        Client client = new Client(host, port);
        CommandHandler handler = new CommandHandler(client);

        try (Scanner scanner = new Scanner(System.in)) {

            boolean connected = false;

            while (true) {

                if (!connected) {
                    try {
                        client.connect();
                        connected = true;
                        System.out.println("Connected to PoliCOM on port " + port);
                    } catch (IOException e) {
                        System.out.println("Connection failed. Retrying in 3 seconds...");
                        Thread.sleep(3000);
                        continue;
                    }
                }

                String command = scanner.nextLine();

                if (command.equalsIgnoreCase("EXIT")) {
                    break;
                }

                try {
                    handler.execute(command);
                } catch (Exception e) {
                    System.out.println("Application error: " + e.getMessage());
                }

                if (!client.isConnected()) {
                    connected = false;
                    System.out.println("Connection lost. Waiting for reconnection...");
                }
            }

            client.disconnect();
            System.out.println("Disconnected");

        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } catch (Exception e) {
            System.out.println("Application error: " + e.getMessage());
        }
    }
}