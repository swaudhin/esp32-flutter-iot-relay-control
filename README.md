# 🚀 ESP32 IoT Relay Control System using Flutter

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter">
  <img src="https://img.shields.io/badge/ESP32-IoT-green">
  <img src="https://img.shields.io/badge/Arduino-IDE-00979D?logo=arduino">
  <img src="https://img.shields.io/badge/Platform-Android-success">
  <img src="https://img.shields.io/badge/Communication-HTTP-orange">
  <img src="https://img.shields.io/badge/License-MIT-yellow">
</p>

---

## 📌 Project Overview

This project is an **IoT-based Relay Control System** developed using **ESP32** and **Flutter**. The ESP32 acts as a **Wi-Fi Hotspot** and **HTTP Web Server**, while the Flutter application functions as an **HTTP Client**.

The Android application sends HTTP GET requests to the ESP32, enabling wireless control of a relay connected to **GPIO12**.

---

## 🎯 Features

- 📱 Flutter Android Application
- 🌐 ESP32 Wi-Fi Hotspot (SoftAP)
- 🖥 HTTP Web Server
- 🔌 Wireless Relay ON/OFF Control
- ⚡ GPIO12 Switching
- 📶 Real-Time Connection Status
- 🎨 Custom App Icon & App Name
- 📦 Android APK Generation
- 🚀 Lightweight and Fast Communication

---

# 🏗 System Architecture

```text
           Android Phone
         (Flutter Application)
                  │
                  │ HTTP GET Request
                  ▼
        ESP32 Wi-Fi Hotspot
      (192.168.4.1)
                  │
                  ▼
        ESP32 HTTP Web Server
                  │
                  ▼
         Arduino Firmware
                  │
                  ▼
      digitalWrite(GPIO12)
                  │
                  ▼
           Relay Module
                  │
                  ▼
          Electrical Load
```

---

# 🔄 Communication Workflow

```text
User Presses Switch
        │
        ▼
Flutter Application
        │
HTTP GET Request
        │
        ▼
ESP32 Web Server
        │
server.handleClient()
        │
        ▼
relayOn() / relayOff()
        │
        ▼
GPIO12 HIGH / LOW
        │
        ▼
Relay Module
        │
        ▼
Electrical Device
```

---

# 🛠 Hardware Used

| Component | Description |
|-----------|-------------|
| ESP32 Development Board | Main Controller |
| Relay Module | Switching Device |
| Android Smartphone | Flutter Application |
| USB Cable | Programming ESP32 |

---

# 💻 Software Used

| Software | Purpose |
|----------|---------|
| Flutter | Android Application |
| Dart | Programming Language |
| Arduino IDE | ESP32 Programming |
| VS Code | Development Environment |
| Git | Version Control |

---

# 📡 API Endpoints

| Endpoint | Description |
|----------|-------------|
| `/` | Check ESP32 Status |
| `/led2on` | Turn Relay ON |
| `/led2off` | Turn Relay OFF |

---

# 📷 Project Images

## Flutter Dashboard

> Add your application screenshot here.

---

## ESP32 Hardware Setup

> Add your hardware setup image here.

---

## Relay ON State

> Add relay ON image here.

---

## Relay OFF State

> Add relay OFF image here.

---

# 🚀 Installation

## Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/esp32-flutter-iot-relay-control.git
```

## Flutter

```bash
flutter pub get
flutter run
```

## ESP32

1. Open Arduino IDE.
2. Install ESP32 Board Package.
3. Open `relay_control.ino`.
4. Select ESP32 Board.
5. Upload the firmware.

---

# 📱 Application

- Connect your Android phone to the Wi-Fi hotspot:

```
SSID : ESP_LED_Control
Password : 12345678
```

- Open the Flutter application.
- Toggle the relay switch.
- The ESP32 will receive the HTTP request and control GPIO12.

---

# 📊 Technologies

- Flutter
- Dart
- ESP32
- Arduino IDE
- HTTP
- Wi-Fi
- Embedded Systems
- IoT

---

# 📈 Future Improvements

- MQTT Integration
- Firebase Cloud
- Multiple Relay Support
- Sensor Monitoring
- User Authentication
- Cloud Dashboard
- Real-Time Notifications

---

# 👨‍💻 Author

**Swaudhin Acharya**

🎓 B.Tech - Computer Science & Engineering  
🏫 National Institute of Technology (NIT) Rourkela  

**Internship Project**  
**eWarn Systems Pvt. Ltd.**

---

# ⭐ If you like this project

Give this repository a ⭐ on GitHub!

---

## 📜 License

This project is licensed under the MIT License.
