import 'package:intl/intl.dart';

/// 한국 원화 금액 포맷터
class KrwFormatter {
  KrwFormatter._();

  /// 기본 금액 포맷팅 (천 단위 구분)
  /// 
  /// [amount] 금액
  /// [unit] '원' 단위 표시 여부 (기본: true)
  static String format(int amount, {bool unit = true}) {
    final formatter = NumberFormat('#,###', 'ko_KR');
    final formatted = formatter.format(amount);
    return unit ? '$formatted원' : formatted;
  }

  /// 한글 단위 표기 (조, 억, 만, 원)
  ///
  /// [amount] 금액
  /// 예: 135003000 -> "1억 3,500만 3,000원"
  /// 예: 1234567890123 -> "1조 2,345억 6,789만 123원"
  static String toKorean(int amount) {
    if (amount == 0) return '0원';

    final isNegative = amount < 0;
    int remain = amount.abs();

    final parts = <String>[];

    // 조 단위 (1,000,000,000,000)
    if (remain >= 1000000000000) {
      final jo = remain ~/ 1000000000000;
      parts.add('$jo조');
      remain %= 1000000000000;
    }

    // 억 단위 (100,000,000)
    if (remain >= 100000000) {
      final eok = remain ~/ 100000000;
      parts.add('${_formatWithComma(eok)}억');
      remain %= 100000000;
    }

    // 만 단위 (10,000)
    if (remain >= 10000) {
      final man = remain ~/ 10000;
      parts.add('${_formatWithComma(man)}만');
      remain %= 10000;
    }

    // 원 단위
    if (remain > 0) {
      parts.add(_formatWithComma(remain));
    }

    final result = parts.join(' ');
    return isNegative ? '-$result원' : '$result원';
  }

  /// 내부용 천 단위 구분 포맷
  static String _formatWithComma(int number) {
    return NumberFormat('#,###', 'ko_KR').format(number);
  }

  /// 한글 단위 표기 (간략형 - 조, 억, 만 단위)
  ///
  /// [amount] 금액
  /// 예: 135003000 -> "1.35억"
  /// 예: 1234567890123 -> "1.23조"
  static String toKoreanCompact(int amount) {
    if (amount == 0) return '0원';

    final isNegative = amount < 0;
    final absAmount = amount.abs();
    String result;

    if (absAmount >= 1000000000000) {
      // 조 단위
      final jo = absAmount / 1000000000000;
      result = '${jo.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '')}조';
    } else if (absAmount >= 100000000) {
      // 억 단위
      final eok = absAmount / 100000000;
      result = '${eok.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '')}억';
    } else if (absAmount >= 10000) {
      // 만 단위
      final man = absAmount / 10000;
      result = '${man.toStringAsFixed(1).replaceAll(RegExp(r'\.?0+$'), '')}만원';
    } else {
      return format(amount);
    }

    return isNegative ? '-$result' : result;
  }

  /// 부호 포함 금액 포맷팅
  /// 
  /// [amount] 금액 (양수/음수)
  /// [unit] '원' 단위 표시 여부
  static String formatSigned(int amount, {bool unit = true}) {
    final formatted = format(amount.abs(), unit: false);
    final sign = amount > 0 ? '+' : amount < 0 ? '-' : '';
    return unit ? '$sign$formatted원' : '$sign$formatted';
  }

  /// 한글 금액 문자열 파싱
  ///
  /// [amountStr] "1조 2,345억 6,789만 123원" 형식의 문자열
  /// 반환: 1234567890123
  /// 지원 단위: 조, 억, 만, 천, 백
  static int? parse(String amountStr) {
    try {
      String cleaned = amountStr.replaceAll('원', '').trim();

      // 음수 처리
      final isNegative = cleaned.startsWith('-') || cleaned.startsWith('△');
      if (isNegative) {
        cleaned = cleaned.substring(1).trim();
      }

      int result = 0;

      // 조 단위 처리
      if (cleaned.contains('조')) {
        final parts = cleaned.split('조');
        final joPart = parts[0].trim().replaceAll(',', '');
        result += int.parse(joPart) * 1000000000000;
        cleaned = parts.length > 1 ? parts[1].trim() : '';
      }

      // 억 단위 처리
      if (cleaned.contains('억')) {
        final parts = cleaned.split('억');
        final eokPart = parts[0].trim().replaceAll(',', '');
        result += int.parse(eokPart) * 100000000;
        cleaned = parts.length > 1 ? parts[1].trim() : '';
      }

      // 만 단위 처리
      if (cleaned.contains('만')) {
        final parts = cleaned.split('만');
        final manPart = parts[0].trim().replaceAll(',', '');
        result += int.parse(manPart) * 10000;
        cleaned = parts.length > 1 ? parts[1].trim() : '';
      }

      // 천 단위 처리
      if (cleaned.contains('천')) {
        final parts = cleaned.split('천');
        final cheonPart = parts[0].trim().replaceAll(',', '');
        result += int.parse(cheonPart) * 1000;
        cleaned = parts.length > 1 ? parts[1].trim() : '';
      }

      // 백 단위 처리
      if (cleaned.contains('백')) {
        final parts = cleaned.split('백');
        final baekPart = parts[0].trim().replaceAll(',', '');
        result += int.parse(baekPart) * 100;
        cleaned = parts.length > 1 ? parts[1].trim() : '';
      }

      // 원 단위 처리
      if (cleaned.isNotEmpty) {
        cleaned = cleaned.replaceAll(',', '');
        result += int.parse(cleaned);
      }

      return isNegative ? -result : result;
    } catch (e) {
      return null;
    }
  }
}

