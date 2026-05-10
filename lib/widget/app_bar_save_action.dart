import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/theme/app_theme.dart';

/// App bar trailing action: accent save button or compact progress indicator.
class AppBarSaveAction extends StatelessWidget {
  const AppBarSaveAction({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: IconButton(
        onPressed: isLoading ? null : onPressed,
        icon: const Icon(Icons.check_rounded),
        style: IconButton.styleFrom(
          backgroundColor: isLoading ? AppColors.accent.withOpacity(0.5) : AppColors.accent,
          foregroundColor: Colors.white,
          padding: EdgeInsets.all(8.r),
        ),
      ),
    );
  }
}
