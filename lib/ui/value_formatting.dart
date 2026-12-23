import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

// Small formatting helpers shared by sections. `null` inputs return `null`,
// which [DetailRow] renders as the localized "Not available".

String? formatDecimal(double? value, {required int fractionDigits}) {
  return value?.toStringAsFixed(fractionDigits);
}

String? formatTimestamp(BuildContext context, int? timestampMillis) {
  if (timestampMillis == null) {
    return null;
  }
  final String localeName = Localizations.localeOf(context).toLanguageTag();
  final DateTime timestamp = DateTime.fromMillisecondsSinceEpoch(
    timestampMillis,
  );
  return DateFormat.yMMMd(localeName).add_Hms().format(timestamp);
}

String formatLocalizedTime(BuildContext context, DateTime time) {
  final String localeName = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.jms(localeName).format(time);
}

String? joinNonEmpty(Iterable<String?> values, String separator) {
  final List<String> presentValues = values
      .whereType<String>()
      .where((value) => value.trim().isNotEmpty)
      .toList(growable: false);
  if (presentValues.isEmpty) {
    return null;
  }
  return presentValues.join(separator);
}
