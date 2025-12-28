import 'package:flutter/material.dart';
import 'motion_tracker.dart';
import 'light_meter.dart';
import 'explorer_tool.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sensor Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MotionTracker(),
    const LightMeter(),
    const ExplorerTool(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.vibration),
            label: 'Motion',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.light_mode),
            label: 'Light',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Location',
          ),
        ],
      ),
    );
  }
}
