import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:notes_app/model/note_model/note_model.dart';
import 'package:notes_app/route_config/route_name.dart';
import 'package:notes_app/widget/note_card.dart';
import 'package:notes_app/widget/home/home_note_actions.dart';

class HomeNotesGrid extends StatelessWidget {
  const HomeNotesGrid({
    super.key,
    required this.notes,
    required this.crossAxisCount,
  });

  final List<Note> notes;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    return MasonryGridView.count(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 100.h),
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: 16.h,
      crossAxisSpacing: 16.w,
      itemCount: notes.length,
      itemBuilder: (context, i) {
        final note = notes[i];
        return Hero(
          tag: note.id,
          child: Material(
            color: Colors.transparent,
            child: NoteCard(
              note: note,
              onTap: () => context.pushNamed(RouteName.note, extra: note),
              onLongPress: () => HomeNoteActions.show(context, note),
            ),
          ),
        );
      },
    );
  }
}
