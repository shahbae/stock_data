import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _rupiahFormatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  /// Untuk tampilan (List, init form, dll)
  static String formatRupiah(num value) {
    return _rupiahFormatter.format(value);
  }

  /// Untuk parsing dari input (Rp 1.000.000 -> 1000000)
  static double parseRupiah(String text) {
    final raw = text.replaceAll(RegExp(r'[^0-9]'), '');
    return raw.isEmpty ? 0 : double.parse(raw);
  }
}
