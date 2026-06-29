
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Digital IoT Platform',
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const DashboardPage(),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const String espIp = "192.168.4.1";

  bool relayControl = false;

  bool espConnected = false;
  bool checkingConnection = true;

  @override
  void initState() {
    super.initState();
    checkEspConnection();
  }

  Future<void> checkEspConnection() async {
    try {
      final response = await http
          .get(
            Uri.parse("http://$espIp"),
          )
          .timeout(const Duration(seconds: 2));

      setState(() {
        espConnected = response.statusCode == 200;
        checkingConnection = false;
      });
    } catch (e) {
      setState(() {
        espConnected = false;
        checkingConnection = false;
      });
    }
  }

Future<void> sendCommand(String endpoint) async {
  try {
    final response = await http.get(
      Uri.parse("http://$espIp/$endpoint"),
    );

    debugPrint("================================");
    debugPrint("Endpoint: $endpoint");
    debugPrint("Status Code: ${response.statusCode}");
    debugPrint("Response: ${response.body}");
    debugPrint("================================");

    checkEspConnection();
  } catch (e) {
    debugPrint("ERROR: $e");

    setState(() {
      espConnected = false;
    });
  }
}

  Widget buildStatCard(
      IconData icon,
      String title,
      String value) {
    return Expanded(
      child: Card(
        color: const Color(0xFF172A45),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(
                icon,
                color: const Color(0xFF64FFDA),
                size: 30,
              ),
              const SizedBox(height: 10),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSwitchCard(
    String title,
    bool value,
    Function(bool) onChanged,
  ) {
    return Card(
      color: const Color(0xFF172A45),
      child: ListTile(
        leading: const Icon(
          Icons.power_settings_new,
          color: Color(0xFF64FFDA),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          value ? "ON" : "OFF",
          style: TextStyle(
            color: value ? Colors.green : Colors.red,
          ),
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget buildInfoCard() {
    return Card(
      color: const Color(0xFF172A45),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(
                  Icons.wifi,
                  color: Color(0xFF64FFDA),
                ),
                SizedBox(width: 10),
                Text(
                  "Hotspot : ESP_LED_Control",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(
                  Icons.language,
                  color: Color(0xFF64FFDA),
                ),
                SizedBox(width: 10),
                Text(
                  "IP : 192.168.4.1",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  espConnected
                      ? Icons.check_circle
                      : Icons.cancel,
                  color: espConnected
                      ? Colors.green
                      : Colors.red,
                ),
                const SizedBox(width: 10),
                Text(
                  espConnected
                      ? "Status : Active"
                      : "Status : Inactive",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildProjectCard() {
    return Card(
      color: const Color(0xFF172A45),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              Icons.business,
              size: 40,
              color: Color(0xFF64FFDA),
            ),
            SizedBox(height: 10),
            Text(
              "Internship Project",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "NIT Rourkela × eWarn Systems Pvt. Ltd.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A192F),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: const Color(0xFF172A45),
        foregroundColor: Colors.white,
        title: Text(
          "⚡ Digital IoT Platform",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Text(
              "IoT Relay Dashboard",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "ESP32 Based Relay Control System",
              style: GoogleFonts.poppins(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: espConnected
                  ? Colors.green.shade100
                  : Colors.red.shade100,
              child: ListTile(
                leading: Icon(
                  espConnected
                      ? Icons.wifi
                      : Icons.wifi_off,
                  color: espConnected
                      ? Colors.green
                      : Colors.red,
                ),
                title: Text(
                  espConnected
                      ? "System Online"
                      : "System Offline",
                ),
                subtitle: Text(
                  espConnected
                      ? "Connected to ESP"
                      : "ESP Not Connected",
                ),
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                buildStatCard(
  Icons.memory,
  "Controls",
  "1",
),
                const SizedBox(width: 10),
                buildStatCard(
                  Icons.check_circle,
                  "Status",
                  espConnected ? "Online" : "Offline",
                ),
              ],
            ),

            const SizedBox(height: 20),

            

            buildSwitchCard(
  "Relay Control",
  relayControl,
  (value) async {
    setState(() {
      relayControl = value;
    });

    await sendCommand(
      value ? "led2on" : "led2off",
    );
  },
),

            

            const SizedBox(height: 20),

            buildInfoCard(),

            const SizedBox(height: 15),

            buildProjectCard(),

            const SizedBox(height: 20),

            const Divider(color: Colors.white30),

            const SizedBox(height: 10),

            Text(
              "Developed By",
              style: GoogleFonts.poppins(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Swaudhin Acharya",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "NIT Rourkela × eWarn Systems Pvt. Ltd.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.email,
                  color: Colors.white70,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  "swaudhinkumara@gmail.com",
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Text(
              "Digital IoT Platform v1.0",
              style: GoogleFonts.poppins(
                color: Colors.white54,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

