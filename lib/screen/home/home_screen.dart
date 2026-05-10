import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/theme/app_theme.dart';
import 'package:notes_app/widget/empty_state.dart';
import 'package:notes_app/widget/error_state.dart';
import 'package:notes_app/widget/notes_list_shimmer.dart';
import 'package:notes_app/widget/responsive_layout.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/route_config/route_name.dart';
import 'package:notes_app/widget/home/home_notes_grid.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context, theme),
            _buildSearchSection(context, theme),
            Expanded(
              child: Consumer<NoteProvider>(
                builder: (context, notes, _) {
                  if (notes.isLoading) {
                    return const NotesListShimmer();
                  }
                  
                  if (notes.errorMessage != null && notes.notes.isEmpty) {
                    return ErrorState(
                      message: notes.errorMessage!,
                      onRetry: () {},
                    );
                  }

                  final visibleNotes = notes.filteredNotes;

                  if (notes.notes.isEmpty) {
                    return EmptyState(
                      title: 'Start your journey',
                      message: 'Your notes will appear here. Tap the button below to create your first note.',
                      icon: Icons.note_add_rounded,
                      onActionPressed: () => context.pushNamed(RouteName.note),
                      actionLabel: 'Create Note',
                    );
                  }

                  if (visibleNotes.isEmpty) {
                    return EmptyState(
                      title: 'No results found',
                      message: 'We couldn\'t find any notes matching "${notes.searchQuery}"',
                      icon: Icons.search_off_rounded,
                    );
                  }

                  if (notes.isListView) {
                    return HomeNotesGrid(notes: visibleNotes, crossAxisCount: 1);
                  }

                  return ResponsiveLayout(
                    mobileBody: HomeNotesGrid(notes: visibleNotes, crossAxisCount: 2),
                    tabletBody: HomeNotesGrid(notes: visibleNotes, crossAxisCount: 3),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ThemeData theme) {
    final notesProvider = context.read<NoteProvider>();
    final isListView = context.select<NoteProvider, bool>((p) => p.isListView);

    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 20.h, 16.w, 8.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _getGreeting(),
                  style: GoogleFonts.outfit(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  'My Notes',
                  style: GoogleFonts.outfit(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => notesProvider.toggleViewMode(),
            icon: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withOpacity(0.1)),
              ),
              child: Icon(
                isListView ? Icons.grid_view_rounded : Icons.view_list_rounded,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          IconButton(
            onPressed: () => context.pushNamed(RouteName.note),
            icon: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: const Icon(Icons.add_rounded, color: AppColors.accent),
            ),
          ),
          SizedBox(width: 4.w),
          IconButton(
            onPressed: () => context.pushNamed(RouteName.profile),
            icon: Container(
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.withOpacity(0.1)),
              ),
              child: const Icon(Icons.person_outline_rounded, color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(BuildContext context, ThemeData theme) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Consumer<NoteProvider>(
        builder: (context, np, _) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              onChanged: np.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search notes...',
                prefixIcon: Icon(Icons.search_rounded, color: AppColors.accent, size: 22.sp),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
                ),
                filled: false,
              ),
            ),
          );
        },
      ),
    );
  }
}
