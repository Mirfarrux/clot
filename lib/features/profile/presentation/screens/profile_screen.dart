import 'dart:io';

import 'package:clot/core/app/bloc/theme_bloc/theme_cubit.dart';
import 'package:clot/core/app/bloc/theme_bloc/theme_state.dart';
import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/features/profile/domain/entities/user_entity.dart';
import 'package:clot/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:clot/features/profile/presentation/widgets/profile_menu_item.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();
  String selectedLanguage = '';

  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      context.read<ProfileBloc>().add(LoadProfile(uid));
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDark = state.themeMode == ThemeMode.dark;
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "profile".tr(),
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 26.sp,
                letterSpacing: 1,
              ),
            ),
            centerTitle: true,
            actions: [
              Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: CircleAvatar(
                  backgroundColor: AppColors.greyLight,
                  child: IconButton(
                    icon: Icon(
                      isDark ? Icons.light_mode : Icons.dark_mode,
                      color: AppColors.mainPurple,
                    ),
                    onPressed: () {
                      context.read<ThemeCubit>().setThemeMode(
                        isDark ? ThemeMode.light : ThemeMode.dark,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          body: BlocConsumer<ProfileBloc, ProfileState>(
            listener: (context, state) {
              if (state is ProfileError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              } else if (state is ProfileLoaded && state.isUpdated) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile updated successfully")),
                );
              }
            },
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ProfileLoaded) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Center(
                          child: CircleAvatar(
                            radius: 50.r,
                            backgroundImage: _pickedImage != null
                                ? FileImage(_pickedImage!)
                                : (state.user.photoUrl != null &&
                                      state.user.photoUrl!.isNotEmpty)
                                ? NetworkImage(state.user.photoUrl!)
                                : null,
                            child:
                                (_pickedImage == null &&
                                    (state.user.photoUrl == null ||
                                        state.user.photoUrl!.isEmpty))
                                ? Icon(Icons.person, size: 50.sp)
                                : null,
                          ),
                        ),
                        SizedBox(height: 30.h),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: AppColors.deepPurple,
                              width: 1.5,
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 15.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    state.user.name,
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    state.user.email,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: AppColors.darkGrey,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                icon: Icon(Icons.edit),
                                onPressed: () => _showEditDialog(state.user),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25.h),
                        ProfileMenuItem(
                          title: 'address'.tr(),
                          icon: Icons.arrow_forward_ios_rounded,
                          route: '/address',
                        ),
                        SizedBox(height: 10.h),
                        ProfileMenuItem(
                          title: 'wishlist'.tr(),
                          icon: Icons.arrow_forward_ios_rounded,
                          route: '/wishlist',
                        ),
                        SizedBox(height: 10.h),
                        ProfileMenuItem(
                          title: 'history'.tr(),
                          icon: Icons.arrow_forward_ios_rounded,
                          route: '/history',
                        ),
                        SizedBox(height: 10.h),
                        ProfileMenuItem(
                          title: 'payment'.tr(),
                          icon: Icons.arrow_forward_ios_rounded,
                          route: '/payment',
                        ),
                        SizedBox(height: 10.h),
                        ProfileMenuItem(
                          title: 'help'.tr(),
                          icon: Icons.arrow_forward_ios_rounded,
                          route: '/help',
                        ),
                        SizedBox(height: 10.h),
                        ProfileMenuItem(
                          title: 'support'.tr(),
                          icon: Icons.arrow_forward_ios_rounded,
                          route: '/support',
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          width: double.infinity,
                          height: 55.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: AppColors.deepPurple,
                              width: 1.5,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 10.h,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'choose_language'.tr(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 17.sp,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  selectedLanguage,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                PopupMenuButton<String>(
                                  icon: Icon(Icons.language),
                                  itemBuilder: (BuildContext context) => [
                                    PopupMenuItem(
                                      value: 'UZ',
                                      child: Text('uzbek'),
                                    ),
                                    PopupMenuItem(
                                      value: 'RU',
                                      child: Text('russian'),
                                    ),
                                    PopupMenuItem(
                                      value: 'EN',
                                      child: Text('english'),
                                    ),
                                  ],
                                  onSelected: (value) {
                                    setState(() {
                                      selectedLanguage = value;
                                    });
                                    if (value == 'UZ') {
                                      context.setLocale(Locale('uz'));
                                    } else if (value == 'RU') {
                                      context.setLocale(Locale('ru'));
                                    } else {
                                      context.setLocale(Locale('en'));
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 30.h),
                        GestureDetector(
                          onTap: () {
                            FirebaseAuth.instance.signOut();
                            context.go("/login");
                          },
                          child: Container(
                            width: double.infinity,
                            height: 55.h,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.mainPurple,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              "logout".tr(),
                              style: TextStyle(
                                color: AppColors.mainWhite,
                                fontWeight: FontWeight.w900,
                                fontSize: 18.sp,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                );
              }
              return SizedBox();
            },
          ),
        );
      },
    );
  }

  void _showEditDialog(UserEntity user) {
    _nameController.text = user.name;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "edit_profile".tr(),
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () async {
                  final pickedFile = await _picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (pickedFile != null) {
                    setState(() {
                      _pickedImage = File(pickedFile.path);
                    });
                  }
                },
                child: CircleAvatar(
                  radius: 40.r,
                  backgroundImage: _pickedImage != null
                      ? FileImage(_pickedImage!)
                      : (user.photoUrl != null && user.photoUrl!.isNotEmpty)
                      ? NetworkImage(user.photoUrl!)
                      : null,
                  child:
                      (_pickedImage == null &&
                          (user.photoUrl == null || user.photoUrl!.isEmpty))
                      ? Icon(Icons.person, size: 50.sp)
                      : null,
                ),
              ),
              SizedBox(height: 20.h),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "full_name".tr(),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("cancel".tr()),
            ),
            ElevatedButton(
              onPressed: () {
                final updatedUser = UserEntity(
                  id: user.id,
                  name: _nameController.text,
                  email: user.email,
                  photoUrl: _pickedImage?.path ?? user.photoUrl,
                );
                context.read<ProfileBloc>().add(EditProfile(updatedUser));
                Navigator.pop(context);
              },
              child: Text("save".tr()),
            ),
          ],
        );
      },
    );
  }
}
