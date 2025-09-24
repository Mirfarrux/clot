import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:clot/core/app/generated/locale_keys.g.dart';
import 'package:clot/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        RegisterRequested(
          nameController.text.trim(),
          emailController.text.trim(),
          passwordController.text.trim(),
        ),
      );
    }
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
                        LocaleKeys.createAccount.tr(),
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 28.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Center(
                      child: Text(
                        LocaleKeys.signUpToGetStarted.tr(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGrey,
                          fontSize: 15.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 60.h),
                    Text(
                      'Full Name',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    TextFormField(
                      controller: nameController,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        hintText: LocaleKeys.fullName.tr(),
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkGrey,
                          fontSize: 13.sp,
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.auto,
                        prefixIcon: const Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? LocaleKeys.enterNameError.tr()
                          : null,
                    ),
                    SizedBox(height: 15.h),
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
                        hintText: LocaleKeys.emailAddress.tr(),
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
                          return LocaleKeys.enterEmailError.tr();
                        }
                        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                        if (!emailRegex.hasMatch(value)) {
                          return LocaleKeys.invalidEmailError.tr();
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 15.h),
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
                          onPressed: _submit,
                          child: state is AuthLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text(
                                  LocaleKeys.register.tr(),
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
                          text: LocaleKeys.alreadyHaveAccount.tr(),
                          style: TextStyle(
                            color: AppColors.black54,
                            fontSize: 16.sp,
                          ),
                          children: [
                            TextSpan(
                              text: " ${LocaleKeys.login.tr()}",
                              style: TextStyle(
                                color: AppColors.mainBlack,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontSize: 16.sp,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.push('/login');
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 70.h),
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
