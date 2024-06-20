import 'package:flutter/material.dart';
import 'package:travelers_companion/features/auth/screens/auth.dart';
import 'package:travelers_companion/global/components/nav/bottom_nav.dart';

import '../map/screens/map.dart';
import '../plan/screens/plan.dart';

class BaseApp extends StatefulWidget {
  const BaseApp({super.key});

  @override
  State<BaseApp> createState() => _BaseAppState();
}

class _BaseAppState extends State<BaseApp> {
  int _selectedIndex = 0;

  // login check

  final List<Widget> _screens = [
    MapScreen(),
    PlanScreen(),
    AuthScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            extendBody: true,
            body: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: IndexedStack(
                index: _selectedIndex,
                children: _screens,
              ),
            ),
            resizeToAvoidBottomInset: false,
            bottomNavigationBar: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                child: BottomNavComp(
                    selected: _selectedIndex, onSelect: _onItemTapped))));
  }
}
