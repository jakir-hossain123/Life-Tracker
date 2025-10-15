import 'package:flutter/material.dart';
import 'package:life_track/screens/routine_screen.dart';

import 'auth/profile_screen.dart';
import 'community_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
   int _index = 0;
  final _pages = [
    const RoutineScreen(),
    const CommunityScreen(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const[
          BottomNavigationBarItem(icon: Icon(Icons.today),label: 'My Routine'),
          BottomNavigationBarItem(icon: Icon(Icons.group),label: 'Community'),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: 'Profile')


        ],
      ),
    );

  }
}
