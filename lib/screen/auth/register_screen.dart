import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/provider/auth/register_provider.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/widget/app_button.dart';
import 'package:notes_app/widget/app_text_field.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
          child: Consumer<RegisterProvider>(
            builder: (context, rp, _) {
              return Form(
                key: rp.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Create Account',
                      style: GoogleFonts.outfit(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Join us and start organizing your thoughts.',
                      style: GoogleFonts.outfit(
                        fontSize: 16.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 40.h),
                    Row(
                      children: [
                        Expanded(
                          child: AppTextField(
                            controller: rp.firstNameController,
                            labelText: 'First Name',
                            hintText: 'John',
                            textInputAction: TextInputAction.next,
                            validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: AppTextField(
                            controller: rp.lastNameController,
                            labelText: 'Last Name',
                            hintText: 'Doe',
                            textInputAction: TextInputAction.next,
                            validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    AppTextField(
                      controller: rp.emailController,
                      labelText: 'Email Address',
                      hintText: 'name@example.com',
                      prefixIcon: const Icon(Icons.email_outlined),
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (v) => (v == null || v.isEmpty) ? 'Email is required' : null,
                    ),
                    SizedBox(height: 20.h),
                    AppTextField(
                      controller: rp.mobileController,
                      labelText: 'Mobile Number',
                      hintText: '1234567890',
                      prefixIcon: const Icon(Icons.phone_outlined),
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      validator: (v) => (v == null || v.isEmpty) ? 'Mobile is required' : null,
                    ),
                    SizedBox(height: 20.h),
                    AppTextField(
                      controller: rp.passwordController,
                      labelText: 'Password',
                      hintText: '••••••••',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      obscureText: rp.obscureTextPassword,
                      suffixIcon: IconButton(
                        onPressed: rp.togglePasswordVisibility,
                        icon: Icon(
                          rp.obscureTextPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          size: 20.sp,
                        ),
                      ),
                      textInputAction: TextInputAction.next,
                      validator: (v) => (v == null || v.length < 6) ? 'Password must be at least 6 characters' : null,
                    ),
                    SizedBox(height: 20.h),
                    AppTextField(
                      controller: rp.confirmPasswordController,
                      labelText: 'Confirm Password',
                      hintText: '••••••••',
                      prefixIcon: const Icon(Icons.lock_reset_rounded),
                      obscureText: rp.obscureTextConfirm,
                      suffixIcon: IconButton(
                        onPressed: rp.toggleConfirmPasswordVisibility,
                        icon: Icon(
                          rp.obscureTextConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          size: 20.sp,
                        ),
                      ),
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => rp.register(),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Please confirm your password';
                        if (v != rp.passwordController.text) return 'Passwords do not match';
                        return null;
                      },
                    ),
                    SizedBox(height: 40.h),
                    AppButton(
                      text: 'Sign Up',
                      onPressed: rp.register,
                      isLoading: rp.isLoading,
                    ),
                    SizedBox(height: 32.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: GoogleFonts.outfit(color: AppColors.textSecondary),
                        ),
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Text(
                            'Log In',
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
    );
  }
}
