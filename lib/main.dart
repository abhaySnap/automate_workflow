import 'package:flutter/material.dart';
import 'package:skills_1/widgets/bottom_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Julius Baer Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2A3569)),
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
  BottomNavigationTab _activeTab = BottomNavigationTab.home;

  static const _tabLabels = {
    BottomNavigationTab.home: 'Home',
    BottomNavigationTab.portfolio: 'Portfolio',
    BottomNavigationTab.invest: 'Invest',
    BottomNavigationTab.reports: 'Reports',
    BottomNavigationTab.more: 'More',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Center(
        child: Text(
          '${_tabLabels[_activeTab]} Screen',
          style: const TextStyle(
            fontSize: 20,
            color: Color(0xFF2A3569),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        activeTab: _activeTab,
        onTabChanged: (tab) => setState(() => _activeTab = tab),
      ),
    );
  }
}
