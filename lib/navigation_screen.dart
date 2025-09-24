import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/core/app/recources/styles/app_media.dart';
import 'package:clot/features/home/presentation/screens/home_screen.dart';
import 'package:clot/features/notification/screens/notification_screen.dart';
import 'package:clot/features/orders/screen/oreder_screen.dart';
import 'package:clot/features/profile/screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavigationScreen extends StatefulWidget {
  final int index; // GoRouter dan keladigan index

  const NavigationScreen({super.key, this.index = 0});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  late int _selectedIndex;

  final List<Widget> _screens = const [
    HomeScreen(),
    NotificationScreen(),
    OrderScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.index;
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: [
          _buildNavItem(AppMediaSvg.home, "Home", 0),
          _buildNavItem(AppMediaSvg.notification, "Notification", 1),
          _buildNavItem(AppMediaSvg.order, "Orders", 2),
          _buildNavItem(AppMediaSvg.profile, "Profile", 3),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(String icon, String label, int index) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        icon,
        height: 24,
        colorFilter: ColorFilter.mode(
          _selectedIndex == index ? AppColors.mainPurple : AppColors.grey,
          BlendMode.srcIn,
        ),
      ),
      label: label,
    );
  }
}
