import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/model/note_model/note_model.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/utils/async_ui.dart';
import 'package:notes_app/utils/notes_toast.dart';
import 'package:notes_app/widget/app_bar_save_action.dart';
import 'package:notes_app/widget/blocking_loading_overlay.dart';
import 'package:notes_app/widget/dialogs/app_dialogs.dart';
import 'package:notes_app/widget/note_sheet_card.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key, this.note});

  final Note? note;

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _titleFocus = FocusNode();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final n = widget.note;
    if (n != null) {
      _titleController.text = n.title;
      _contentController.text = n.content;
    }
    if (n == null) {
      Future.delayed(const Duration(milliseconds: 300), () => _titleFocus.requestFocus());
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _titleFocus.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    if (_isLoading) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final notes = context.read<NoteProvider>();
    await scheduleLoaderPaint();
    final isEditing = widget.note != null;

    try {
      if (isEditing) {
        await notes.updateNote(
          id: widget.note!.id,
          title: _titleController.text.trim(),
          content: _contentController.text.trim(),
        );
      } else {
        await notes.addNote(
          title: _titleController.text.trim(),
          content: _contentController.text.trim(),
        );
      }
      
      if (mounted) {
        NotesToast.instance.successToast(
          toast: isEditing ? 'Note updated successfully' : 'Note added successfully',
        );
        setState(() => _isLoading = false);
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        NotesToast.instance.errorToast(
          toast: 'Could not save note: ${e.toString()}',
        );
      }
    }
  }

  Future<void> _deleteNote() async {
    final confirmed = await AppDialogs.showConfirmDialog(
      context,
      title: 'Delete Note?',
      message: 'Are you sure you want to delete this note?',
      confirmLabel: 'Delete',
      isDangerous: true,
    );

    if (confirmed == true) {
      setState(() => _isLoading = true);
      try {
        await context.read<NoteProvider>().deleteNote(widget.note!.id);
        if (mounted) {
          NotesToast.instance.successToast(toast: 'Note deleted');
          context.pop();
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isLoading = false);
          NotesToast.instance.errorToast(toast: 'Failed to delete note');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.note != null;

    return Hero(
      tag: widget.note?.id ?? 'new_note',
      child: PopScope(
        canPop: !_isLoading,
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            elevation: 0,
            leading: IconButton(
              onPressed: _isLoading ? null : () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
            title: Text(
              isEditing ? 'Edit Note' : 'New Note',
              style: GoogleFonts.outfit(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              if (isEditing)
                IconButton(
                  onPressed: _isLoading ? null : _deleteNote,
                  icon: const Icon(Icons.delete_outline_rounded),
                  color: Colors.redAccent,
                ),
              AppBarSaveAction(
                isLoading: _isLoading,
                onPressed: _saveNote,
              ),
            ],
          ),
          body: Stack(
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(24.r),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        NoteSheetCard(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                          child: TextFormField(
                            controller: _titleController,
                            focusNode: _titleFocus,
                            style: GoogleFonts.outfit(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Title',
                              hintStyle: GoogleFonts.outfit(
                                color: AppColors.textSecondary.withOpacity(0.3),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              contentPadding: EdgeInsets.zero,
                            ),
                            textCapitalization: TextCapitalization.sentences,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        NoteSheetCard(
                          child: TextFormField(
                            controller: _contentController,
                            style: GoogleFonts.outfit(
                              fontSize: 16.sp,
                              color: AppColors.textPrimary,
                              height: 1.6,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Start writing your thoughts...',
                              hintStyle: GoogleFonts.outfit(
                                color: AppColors.textSecondary.withOpacity(0.3),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              contentPadding: EdgeInsets.zero,
                            ),
                            textCapitalization: TextCapitalization.sentences,
                            maxLines: null,
                            minLines: 15,
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Content cannot be empty' : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
