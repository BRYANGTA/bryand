import 'package:flutter/material.dart';
import 'package:wear_os/screens/home_screen.dart';
import 'package:wear_os/screens/activity_screen.dart';
import 'package:wear_os/screens/heart_rate_screen.dart';
import 'package:wear_os/screens/steps_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const StepsScreen(),
    const HeartRateScreen(),
    const ActivityScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_walk),
            label: 'Pasos',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Corazón'),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Actividad',
          ),
        ],
      ),
    );
  }
}
