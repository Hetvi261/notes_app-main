import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/model/user_model/user_model.dart';
import 'package:notes_app/route_config/route_name.dart';
import 'package:notes_app/services/auth_service.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/widget/dialogs/app_dialogs.dart';
import 'package:notes_app/widget/profile/profile_menu_item.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isActionLoading = false;

  @override
  Widget build(BuildContext context) {
    final authService = context.read<AuthService>();

    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('Profile'),
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
          ),
          body: (() {
            final user = context.watch<UserModel?>();
            
            if (user == null) {
              return const Center(child: CircularProgressIndicator());
            }
            
            return SingleChildScrollView(
              padding: EdgeInsets.all(24.r),
              child: Column(
                children: [

                  Text(
                    user.fullName,
                    style: GoogleFonts.outfit(
                      fontSize: 26.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    user.email,
                    style: GoogleFonts.outfit(
                      fontSize: 16.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  
                  ProfileMenuItem(
                    icon: Icons.person_outline_rounded,
                    title: 'Edit Profile',
                    onTap: () {
                      context.pushNamed(RouteName.editProfile, extra: user);
                    },
                  ),
                  
                  ProfileMenuItem(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    isDestructive: true,
                    onTap: () async {
                      final confirmed = await AppDialogs.showConfirmDialog(
                        context,
                        title: 'Logout?',
                        message: 'Are you sure you want to log out?',
                        confirmLabel: 'Logout',
                      );

                      if (confirmed == true) {
                        setState(() => _isActionLoading = true);
                        await authService.signOut();
                        if (mounted) context.goNamed(RouteName.login);
                      }
                    },
                  ),
                  
                  ProfileMenuItem(
                    icon: Icons.delete_forever_rounded,
                    title: 'Delete Account',
                    isDestructive: true,
                    onTap: () async {
                      final confirmed = await AppDialogs.showConfirmDialog(
                        context,
                        title: 'Delete Account?',
                        message: 'This action is permanent and cannot be undone. All your notes will be lost.',
                        confirmLabel: 'Delete',
                        isDangerous: true,
                      );

                      if (confirmed == true) {
                        setState(() => _isActionLoading = true);
                        try {
                          await authService.deleteAccount();
                          if (mounted) context.goNamed(RouteName.login);
                        } catch (e) {
                          if (mounted) {
                            setState(() => _isActionLoading = false);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Failed to delete account. Please re-authenticate and try again.')),
                            );
                          }
                        }
                      }
                    },
                  ),
                ],
              ),
            );
          })(),
        ),
        if (_isActionLoading)
          Container(
            color: Colors.black.withOpacity(0.3),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }
}
