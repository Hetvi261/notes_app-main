import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:notes_app/utils/shimmer/shimmer.dart';
import 'package:notes_app/widget/responsive_layout.dart';

class NotesListShimmer extends StatelessWidget {
  const NotesListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobileBody: _ShimmerGrid(count: 6, crossAxisCount: 2),
      tabletBody: _ShimmerGrid(count: 8, crossAxisCount: 3),
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  const _ShimmerGrid({required this.count, required this.crossAxisCount});

  final int count;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.colorScheme.surfaceContainerHighest.withOpacity(0.4);
    final highlight = theme.colorScheme.surface;

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: GridView.builder(
        padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 100.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16.w,
          mainAxisSpacing: 16.h,
          childAspectRatio: 0.85,
        ),
        itemCount: count,
        itemBuilder: (_, __) => const _ShimmerNoteTile(),
      ),
    );
  }
}

class _ShimmerNoteTile extends StatelessWidget {
  const _ShimmerNoteTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
      ),
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _line(height: 18.h, width: 0.5.sw),
          SizedBox(height: 12.h),
          _line(height: 14.h, width: double.infinity),
          SizedBox(height: 8.h),
          _line(height: 14.h, width: double.infinity),
          SizedBox(height: 8.h),
          _line(height: 14.h, width: 0.3.sw),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _line(height: 20.h, width: 60.w, radius: 10.r),
              _line(height: 16.h, width: 16.w, radius: 4.r),
            ],
          ),
        ],
      ),
    );
  }

  Widget _line({required double height, required double width, double? radius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius ?? 6.r),
      ),
    );
  }
}
