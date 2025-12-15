import 'package:intl/intl.dart';

class NumberFormatter {
  static final NumberFormat _thousandFormatter = NumberFormat.decimalPattern(
    'id_ID',
  );

  /// Untuk tampilan stok / quantity
  static String format(int value) {
    return _thousandFormatter.format(value);
  }

  /// Untuk parsing dari input UI
  static int parse(String text) {
    final raw = text.replaceAll(RegExp(r'[^0-9]'), '');
    return raw.isEmpty ? 0 : int.parse(raw);
  }
}
