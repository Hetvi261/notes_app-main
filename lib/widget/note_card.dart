import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/model/note_model/note_model.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/utils/note_date_formatter.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    this.onLongPress,
  });

  final Note note;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  Color _getCardColor() {
    int index = note.id.hashCode % AppColors.noteColors.length;
    return AppColors.noteColors[index.abs()];
  }

  Color _getBorderColor() {
    int index = note.id.hashCode % AppColors.noteBorderColors.length;
    return AppColors.noteBorderColors[index.abs()];
  }

  @override
  Widget build(BuildContext context) {
    final dateLine = NoteDateFormatter.forCard(note.updatedAt ?? note.createdAt);
    final accentColor = _getBorderColor();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: accentColor.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            onLongPress: onLongPress,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 4.h,
                  child: Container(color: accentColor),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20.r, 24.r, 20.r, 20.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (note.title.isNotEmpty) ...[
                        Text(
                          note.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            height: 1.2,
                            letterSpacing: -0.2,
                          ),
                        ),
                        SizedBox(height: 10.h),
                      ],
                      if (note.content.isNotEmpty) ...[
                        Text(
                          note.content,
                          maxLines: 6,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 14.sp,
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 12.sp,
                            color: AppColors.textSecondary.withOpacity(0.5),
                          ),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text(
                              dateLine,
                              style: GoogleFonts.outfit(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary.withOpacity(0.7),
                              ),
                            ),
                          ),
                          Icon(
                            Icons.more_vert_rounded,
                            size: 16.sp,
                            color: AppColors.textSecondary.withOpacity(0.3),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
