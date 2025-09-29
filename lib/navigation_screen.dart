import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/core/app/recources/styles/app_media.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class NavigationScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const NavigationScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        selectedItemColor: AppColors.mainBlack,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12.sp,
        ),
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.home,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                navigationShell.currentIndex == 0
                    ? AppColors.blue
                    : AppColors.darkGrey,
                BlendMode.srcIn,
              ),
            ),
            label: "home".tr(),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.notification,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                navigationShell.currentIndex == 1
                    ? AppColors.blue
                    : AppColors.darkGrey,
                BlendMode.srcIn,
              ),
            ),
            label: "notification".tr(),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.order,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                navigationShell.currentIndex == 2
                    ? AppColors.blue
                    : AppColors.darkGrey,
                BlendMode.srcIn,
              ),
            ),
            label: "orders".tr(),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              AppMediaSvg.profile,
              height: 24.h,
              colorFilter: ColorFilter.mode(
                navigationShell.currentIndex == 3
                    ? AppColors.blue
                    : AppColors.darkGrey,
                BlendMode.srcIn,
              ),
            ),
            label: "profile".tr(),
          ),
        ],
      ),
    );
  }
}
