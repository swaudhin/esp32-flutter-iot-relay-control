#include <WiFi.h>
#include <WebServer.h>

// Wi-Fi Hotspot Credentials
const char* ssid = "ESP_LED_Control";
const char* password = "12345678";

// Create Web Server on Port 80
WebServer server(80);

// Relay connected to GPIO12
#define RELAY_PIN 12

// Home Page
void handleRoot() {
  server.send(200, "text/plain", "ESP32 IoT Relay Control Server Online");
}

// Relay ON
void relayOn() {
  digitalWrite(RELAY_PIN, HIGH);
  server.send(200, "text/plain", "Relay ON");
}

// Relay OFF
void relayOff() {
  digitalWrite(RELAY_PIN, LOW);
  server.send(200, "text/plain", "Relay OFF");
}

void setup() {
  Serial.begin(115200);

  // Configure Relay Pin
  pinMode(RELAY_PIN, OUTPUT);
  digitalWrite(RELAY_PIN, LOW);

  // Start Wi-Fi Hotspot
  WiFi.softAP(ssid, password);

  Serial.println("------------------------------------");
  Serial.println("ESP32 Wi-Fi Hotspot Started");
  Serial.print("SSID : ");
  Serial.println(ssid);
  Serial.print("Password : ");
  Serial.println(password);
  Serial.print("IP Address : ");
  Serial.println(WiFi.softAPIP());
  Serial.println("------------------------------------");

  // Register API Endpoints
  server.on("/", handleRoot);
  server.on("/led2on", relayOn);
  server.on("/led2off", relayOff);

  // Start Server
  server.begin();

  Serial.println("HTTP Server Started");
}

void loop() {
  // Listen for Incoming HTTP Requests
  server.handleClient();
}