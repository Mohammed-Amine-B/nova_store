/// Generates a product code from its name, e.g. "Coca Cola 1L" -> "CC1L".
/// Words that are purely letters contribute their first letter (uppercased).
/// Words containing digits (size/unit tokens like "1L", "500G") are kept whole.
String generateProductCode(String name) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  final buffer = StringBuffer();
  for (final word in words) {
    final hasDigit = word.contains(RegExp(r'[0-9]'));
    if (hasDigit) {
      buffer.write(word.toUpperCase());
    } else {
      buffer.write(word[0].toUpperCase());
    }
  }
  final code = buffer.toString();
  return code.isEmpty ? 'PROD' : code;
}