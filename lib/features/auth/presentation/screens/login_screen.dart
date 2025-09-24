import 'package:clot/core/app/generated/locale_keys.g.dart';
import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/core/app/recources/styles/app_media.dart';
import 'package:clot/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clot/features/auth/presentation/widgets/tap_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  int selectedIndex = -1;
  bool _obscurePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.mainWhite,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.sp),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is Authenticated) {
                  context.go('/');
                } else if (state is AuthError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        LocaleKeys.welcomeBack.tr(),
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 28.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Center(
                      child: Text(
                        LocaleKeys.enterDetailsToLogin.tr(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGrey,
                          fontSize: 15.sp,
                        ),
                      ),
                    ),

                    SizedBox(height: 70.h),
                    Text(
                      'Email',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: LocaleKeys.enterEmail.tr(),
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGrey,
                          fontSize: 13.sp,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        prefixIcon: const Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return LocaleKeys.emailEmptyError.tr();
                        }
                        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                        if (!emailRegex.hasMatch(value)) {
                          return LocaleKeys.emailInvalidError.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'Password',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    TextFormField(
                      controller: passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        hintText: LocaleKeys.enterPassword.tr(),
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGrey,
                          fontSize: 13.sp,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return LocaleKeys.passwordEmptyError.tr();
                        }
                        if (value.length < 6) {
                          return LocaleKeys.passwordLengthError.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 50.h),
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        height: 55.h,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.mainPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthBloc>().add(
                                LoginRequested(
                                  emailController.text.trim(),
                                  passwordController.text.trim(),
                                ),
                              );
                            }
                          },
                          child: state is AuthLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Text(
                                  LocaleKeys.login.tr(),
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    color: AppColors.mainWhite,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: LocaleKeys.dontHaveAccount.tr(),
                          style: TextStyle(
                            color: AppColors.black54,
                            fontSize: 16.sp,
                          ),
                          children: [
                            TextSpan(
                              text: " ${LocaleKeys.register.tr()}",
                              style: TextStyle(
                                color: AppColors.mainBlack,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontSize: 16.sp,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.push('/register');
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: AppColors.black54,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Text(
                            LocaleKeys.orContinueWith.tr(),
                            style: TextStyle(
                              color: AppColors.black54,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColors.black54,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 0;
                        });
                      },
                      child: TapContainer(
                        text: LocaleKeys.continueWithGoogle.tr(),
                        image: Image.asset(
                          AppMedia.google,
                          width: 20.w,
                          height: 20.h,
                        ),
                        isSelected: selectedIndex == 0,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = 1;
                        });
                      },
                      child: TapContainer(
                        text: LocaleKeys.continueWithFacebook.tr(),
                        image: Image.asset(
                          AppMedia.facebook,
                          width: 20.w,
                          height: 20.h,
                        ),
                        isSelected: selectedIndex == 1,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
