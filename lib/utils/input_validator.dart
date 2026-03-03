class InputValidator {
  static const int maxLength = 120;
  static final RegExp _asciiPrintable = RegExp(r'^[\x20-\x7E]+$');

  static String? validateForCode(String input) {
    final trimmed = input.trim();

    if (trimmed.isEmpty) {
      return '빈 문자열은 허용되지 않습니다.';
    }
    if (trimmed.length > maxLength) {
      return '최대 $maxLength자까지 입력할 수 있습니다.';
    }
    if (!_asciiPrintable.hasMatch(trimmed)) {
      return '이번 실습에서는 영문/숫자/기호(ASCII)만 허용합니다.';
    }
    return null;
  }
}
