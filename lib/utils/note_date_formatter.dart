import 'package:intl/intl.dart';

/// Display helpers for note timestamps on cards and sheets.
class NoteDateFormatter {
  NoteDateFormatter._();

  static final _listFormat = DateFormat('MMM d, y • h:mm a');

  static String forCard(DateTime? at) {
    if (at == null) return '';
    return _listFormat.format(at.toLocal());
  }
}
