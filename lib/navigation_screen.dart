import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/core/app/recources/styles/app_media.dart';
import 'package:clot/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'features/notification/screens/notification_screen.dart';
import 'features/orders/screen/oreder_screen.dart';
import 'features/profile/screen/profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigationScreen(),
    );
  }
}

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens =  [
    HomeScreen(),
    NotificationScreen(),
    OrderScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.home,
              height: 24,
              colorFilter: ColorFilter.mode(
                _selectedIndex == 0 ? AppColors.mainPurple : AppColors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.notification,
              height: 24,
              colorFilter: ColorFilter.mode(
                _selectedIndex == 1 ? AppColors.mainPurple : AppColors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.order,
              height: 24,
              colorFilter: ColorFilter.mode(
                _selectedIndex == 2 ? AppColors.mainPurple : AppColors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.profile,
              height: 24,
              colorFilter: ColorFilter.mode(
                _selectedIndex == 3 ? AppColors.mainPurple : AppColors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
