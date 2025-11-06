import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WifiControlScreen extends StatefulWidget {
  const WifiControlScreen({super.key});

  @override
  State<WifiControlScreen> createState() => _WifiControlScreenState();
}

class _WifiControlScreenState extends State<WifiControlScreen> {
  double servo1 = 90;
  double servo2 = 90;
  double servo3 = 90;
  double servo4 = 90;

  List<dynamic> poses = [];

  final String baseUrl = "http://xxx.x.x.x/robot";//  I Replaced it with my IP

  Future<void> savePosition() async {
    await http.post(
      Uri.parse("$baseUrl/save_position.php"),
      body: {
        "servo1": servo1.toInt().toString(),
        "servo2": servo2.toInt().toString(),
        "servo3": servo3.toInt().toString(),
        "servo4": servo4.toInt().toString(),
      },
    );
    getPositions();
  }

  Future<void> getPositions() async {
    final res = await http.get(Uri.parse("$baseUrl/get_positions.php"));
    if (res.statusCode == 200) {
      setState(() {
        poses = json.decode(res.body);
      });
    }
  }

  Future<void> sendToAngles(List<String> angles) async {
    try {
      var response = await http.post(
        Uri.parse("$baseUrl/Angles.php"),
        body: {"angles": "{${angles.join(',')}}"},
      );
      print(response.body);
    } catch (e) {
      print("Error sending angles: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    getPositions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wi-Fi Control Panel")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            slider("Servo 1", servo1, (v) => setState(() => servo1 = v)),
            slider("Servo 2", servo2, (v) => setState(() => servo2 = v)),
            slider("Servo 3", servo3, (v) => setState(() => servo3 = v)),
            slider("Servo 4", servo4, (v) => setState(() => servo4 = v)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      servo1 = servo2 = servo3 = servo4 = 90;
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                  child: const Text("Reset"),
                ),
                ElevatedButton(
                  onPressed: savePosition,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent),
                  child: const Text("Save"),
                ),
              ],
            ),
            const SizedBox(height: 25),
            const Text(
              "Saved Positions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: poses.length,
                itemBuilder: (context, index) {
                  final pose = poses[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      title: Text(
                        "ID:${pose['id']} | S1:${pose['servo1']} | S2:${pose['servo2']} | S3:${pose['servo3']} | S4:${pose['servo4']}",
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          sendToAngles([
                            pose['servo1'],
                            pose['servo2'],
                            pose['servo3'],
                            pose['servo4'],
                          ]);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                        child: const Text("Send"),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget slider(String label, double value, Function(double) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label: ${value.toInt()}°",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Slider(
          value: value,
          min: 0,
          max: 180,
          activeColor: Colors.blueAccent,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
