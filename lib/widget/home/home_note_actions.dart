import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/model/note_model/note_model.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/route_config/route_name.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/widget/dialogs/app_dialogs.dart';
import 'package:provider/provider.dart';

class HomeNoteActions {
  static Future<void> show(BuildContext context, Note note) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 12.h),
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'Note Actions',
                  style: GoogleFonts.outfit(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16.h),
                ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: const Icon(Icons.edit_rounded, color: AppColors.accent),
                  ),
                  title: Text('Edit Note', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
                  onTap: () {
                    Navigator.pop(ctx);
                    context.pushNamed(RouteName.note, extra: note);
                  },
                ),
                ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: const Icon(Icons.delete_rounded, color: AppColors.error),
                  ),
                  title: Text('Delete Note', style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: AppColors.error)),
                  onTap: () async {
                    Navigator.pop(ctx);
                    final confirmed = await AppDialogs.showConfirmDialog(
                      context,
                      title: 'Delete Note?',
                      message: 'Are you sure you want to delete this note? This action cannot be undone.',
                      confirmLabel: 'Delete',
                      isDangerous: true,
                    );

                    if (confirmed == true && context.mounted) {
                      await context.read<NoteProvider>().deleteNote(note.id);
                    }
                  },
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
