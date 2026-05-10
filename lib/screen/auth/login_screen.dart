import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/provider/auth/login_provider.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/widget/app_button.dart';
import 'package:notes_app/widget/app_text_field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
            child: Consumer<LoginProvider>(
              builder: (context, np, _) {
                return Form(
                  key: np.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 120.h,
                        width: 120.h,
                        alignment: Alignment.center,
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 32.h),
                      Text(
                        'Welcome Back!',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Log in to access your notes and ideas.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          fontSize: 16.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 48.h),
                      AppTextField(
                        controller: np.emailController,
                        labelText: 'Email Address',
                        hintText: 'name@example.com',
                        prefixIcon: const Icon(Icons.email_outlined),
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.isEmpty) ? 'Email is required' : null,
                      ),
                      SizedBox(height: 24.h),
                      AppTextField(
                        controller: np.passwordController,
                        labelText: 'Password',
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        obscureText: np.obscureText,
                        suffixIcon: IconButton(
                          onPressed: np.obscureTextToggle,
                          icon: Icon(
                            np.obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            size: 20.sp,
                          ),
                        ),
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => np.login(),
                        validator: (v) => (v == null || v.isEmpty) ? 'Password is required' : null,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => context.push('/login/forgot'),
                          child: const Text('Forgot Password?'),
                        ),
                      ),
                      SizedBox(height: 32.h),
                      AppButton(
                        text: 'Log In',
                        onPressed: np.login,
                        isLoading: np.isLoading,
                      ),
                      SizedBox(height: 48.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: GoogleFonts.outfit(color: AppColors.textSecondary),
                          ),
                          GestureDetector(
                            onTap: () => context.push('/login/register'),
                            child: Text(
                              'Sign Up',
                              style: GoogleFonts.outfit(
                                color: AppColors.accent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
