import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/provider/profile_provider.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/widget/app_button.dart';
import 'package:notes_app/widget/app_text_field.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: Consumer<ProfileProvider>(
        builder: (context, pp, _) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(32.r),
            child: Form(
              key: pp.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: pp.firstNameController,
                          labelText: 'First Name',
                          hintText: 'John',
                          validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: AppTextField(
                          controller: pp.lastNameController,
                          labelText: 'Last Name',
                          hintText: 'Doe',
                          validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  AppTextField(
                    controller: pp.emailController,
                    labelText: 'Email Address',
                    hintText: 'name@example.com',
                    prefixIcon: const Icon(Icons.email_outlined),
                    enabled: false, // Email usually shouldn't be edited easily
                  ),
                  SizedBox(height: 20.h),
                  AppTextField(
                    controller: pp.mobileController,
                    labelText: 'Mobile Number',
                    hintText: '1234567890',
                    prefixIcon: const Icon(Icons.phone_outlined),
                  ),
                  SizedBox(height: 40.h),
                  AppButton(
                    text: 'Save Changes',
                    onPressed: pp.updateProfile,
                    isLoading: pp.isLoading,
                  ),
                  SizedBox(height: 24.h),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Cancel',
                      style: GoogleFonts.outfit(color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
