import 'package:flutter/material.dart';
import 'motion_tracker.dart';
import 'explorer_tool.dart';
import 'light_meter.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SensorDashboard(),
  ));
}

class SensorDashboard extends StatelessWidget {
  const SensorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chương 20: Cảm biến & Thực tế")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildButton(
              context, 
              "Bài 1: Motion Tracker (Đo lắc)", 
              Icons.vibration, 
              Colors.blue,
              const MotionTracker()
            ),
            const SizedBox(height: 16),
            _buildButton(
              context, 
              "Bài 2: Explorer Tool (GPS/La bàn)", 
              Icons.explore, 
              Colors.green,
              const ExplorerTool()
            ),
            const SizedBox(height: 16),
            _buildButton(
              context, 
              "Bài 3: Light Meter (Đo sáng)", 
              Icons.light_mode, 
              Colors.orange,
              const LightMeter()
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String title, IconData icon, Color color, Widget page) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      icon: Icon(icon, size: 30),
      label: Text(title, style: const TextStyle(fontSize: 18)),
    );
  }
}