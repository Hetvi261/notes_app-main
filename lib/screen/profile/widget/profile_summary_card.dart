import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/model/user_model/user_model.dart';
import 'package:notes_app/services/auth_service.dart';
import 'package:notes_app/utils/shimmer/shimmer.dart';
import 'package:provider/provider.dart';

class ProfileInformation extends StatefulWidget {
  const ProfileInformation({super.key, required this.onEdit});

  final Future<void> Function(UserModel model) onEdit;

  @override
  State<ProfileInformation> createState() => ProfileInformationState();
}

class ProfileInformationState extends State<ProfileInformation> {
  void update() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: context.read<AuthService>().getUserData(),
      builder: (context, AsyncSnapshot<UserModel?> snapshot) {
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.data != null) {
          return ProfileSummaryCard(
            userModel: snapshot.data as UserModel,
            onEdit: () async {
              if (snapshot.data != null) {
                await widget.onEdit(snapshot.data as UserModel);
                update();
              }
            },
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            LinearProgressIndicator(
              minHeight: 3.h,
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(2.r)),
            ),
            SizedBox(height: 12.h),
            const ProfileSummaryCardShimmer(),
          ],
        );
      },
    );
  }
}

class ProfileSummaryCard extends StatelessWidget {
  final VoidCallback? onEdit;
  final UserModel userModel;

  const ProfileSummaryCard({
    required this.userModel,
    this.onEdit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.94),
            scheme.primaryContainer.withOpacity(0.35),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26.r),
        border: Border.all(color: Colors.white.withOpacity(0.92)),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withOpacity(0.06),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userModel.fullName,
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A)),
                  ),
                  SizedBox(height: 6.h),
                  if (userModel.mobile.isNotEmpty)
                    Text(
                      userModel.mobile,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 14.sp,
                          color: const Color(0xFF64748B),
                          fontWeight: FontWeight.w600),
                    ),
                  SizedBox(height: 4.h),
                  if (userModel.accountCreation.isNotEmpty)
                    Text(
                      'Member since · ${userModel.accountCreation}',
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 13.sp,
                          color: scheme.primary,
                          fontWeight: FontWeight.w700),
                    ),
                ],
              ),
              InkWell(
                onTap: onEdit,
                borderRadius: BorderRadius.circular(30.r),
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        scheme.primary.withOpacity(0.14),
                        scheme.secondary.withOpacity(0.1),
                      ],
                    ),
                    border: Border.all(color: Colors.white.withOpacity(0.85)),
                  ),
                  child: Icon(Icons.edit_rounded,
                      color: scheme.primary, size: 20.sp),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProfileSummaryCardShimmer extends StatelessWidget {
  const ProfileSummaryCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.94),
            scheme.primaryContainer.withOpacity(0.35),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26.r),
        border: Border.all(color: Colors.white.withOpacity(0.92)),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerBox(width: 120.w, height: 20.h),
                    SizedBox(height: 10.h),
                    shimmerBox(width: 80.w, height: 15.h),
                    SizedBox(height: 10.h),
                    shimmerBox(width: 100.w, height: 15.h),
                  ],
                ),
                // Edit Icon
                Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.3),
                  ),
                  child: shimmerBox(
                      width: 20.w, height: 20.w, shape: BoxShape.circle),
                ),
              ],
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget shimmerBox({
    required double width,
    required double height,
    double borderRadius = 8,
    BoxShape shape = BoxShape.rectangle,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey,
        shape: shape,
        borderRadius: shape == BoxShape.rectangle
            ? BorderRadius.circular(borderRadius)
            : null,
      ),
    );
  }
}
