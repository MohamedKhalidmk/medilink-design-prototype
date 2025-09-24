import 'package:flutter/material.dart';
import 'package:medilink/screens/chatbot_screen.dart';
import 'package:medilink/widgets/bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1; // Start with chat screen selected

  final List<Widget> _screens = [
    const Placeholder(), // Home screen
    const ChatbotScreen(), // Chat screen
    const Placeholder(), // Activity screen
    const Placeholder(), // Profile screen
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
