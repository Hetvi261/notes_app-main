import 'package:flutter/scheduler.dart';

/// After `setState` turns loading on, yields so the loader can paint before await work.
Future<void> scheduleLoaderPaint() async {
  await Future<void>.delayed(Duration.zero);
  await SchedulerBinding.instance.endOfFrame;
}
