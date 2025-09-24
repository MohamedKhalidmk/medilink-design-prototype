import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        backgroundColor: Colors.transparent,
        elevation: 0,
        height: 64,
        destinations: [
          NavigationDestination(
            icon: Icon(
              Icons.home_outlined,
              color:
                  currentIndex == 0
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
            ),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.chat_bubble_outline,
              color:
                  currentIndex == 1
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
            ),
            label: 'My Chats',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.bar_chart_outlined,
              color:
                  currentIndex == 2
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
            ),
            label: 'Activity',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.person_outline,
              color:
                  currentIndex == 3
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
