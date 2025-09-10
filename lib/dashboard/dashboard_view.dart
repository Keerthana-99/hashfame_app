import 'package:flutter/material.dart';
import 'package:hashfame_app/common_widget/appbar.dart';
import 'package:hashfame_app/common_widget/bottom_nav_bar.dart';
import 'package:hashfame_app/Marketplace/view/marketplace.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [
    Center(child: Text('No data found')),
    Center(child: Marketplace()),
    Center(child: Text('No data found')),
    Center(child: Text('No data found')),
    Center(child: Text('No data found')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: _selectedIndex == 0 ?'Explore': _selectedIndex == 1 ? 'Marketplace': _selectedIndex == 2 ? 'Requests': _selectedIndex == 3 ? 'Messages': 'Profile',),
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
);
  }
}
