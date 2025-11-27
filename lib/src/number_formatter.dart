import 'dart:math' show pow;
import 'package:intl/intl.dart';

/// 숫자 포맷터
class NumberFormatter {
  NumberFormatter._();

  /// 기본 숫자 포맷팅 (천 단위 구분)
  /// 
  /// [number] 숫자
  static String format(int number) {
    final formatter = NumberFormat('#,###', 'ko_KR');
    return formatter.format(number);
  }

  /// 소수점 포함 숫자 포맷팅
  /// 
  /// [number] 숫자
  /// [decimals] 소수점 자릿수 (기본: 2)
  static String formatDouble(double number, {int decimals = 2}) {
    final formatter = NumberFormat('#,##0.${'0' * decimals}', 'ko_KR');
    return formatter.format(number);
  }

  /// 한글 단위 표기 (조, 억, 만)
  ///
  /// [number] 숫자
  /// 예: 12345 -> "1만 2,345"
  /// 예: 1234567890123 -> "1조 2,345억 6,789만 123"
  static String toKorean(int number) {
    if (number == 0) return '0';

    final isNegative = number < 0;
    int remain = number.abs();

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
      parts.add('${format(eok)}억');
      remain %= 100000000;
    }

    // 만 단위 (10,000)
    if (remain >= 10000) {
      final man = remain ~/ 10000;
      parts.add('${format(man)}만');
      remain %= 10000;
    }

    // 나머지
    if (remain > 0) {
      parts.add(format(remain));
    }

    final result = parts.join(' ');
    return isNegative ? '-$result' : result;
  }

  /// 한글 단위 표기 (간략형 - 조, 억, 만)
  ///
  /// [number] 숫자
  /// 예: 1234567 -> "123.5만"
  /// 예: 1234567890123 -> "1.23조"
  static String toKoreanCompact(int number) {
    if (number == 0) return '0';

    final isNegative = number < 0;
    final absNumber = number.abs();
    String result;

    if (absNumber >= 1000000000000) {
      // 조 단위
      final jo = absNumber / 1000000000000;
      result = '${jo.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '')}조';
    } else if (absNumber >= 100000000) {
      // 억 단위
      final eok = absNumber / 100000000;
      result = '${eok.toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '')}억';
    } else if (absNumber >= 10000) {
      // 만 단위
      final man = absNumber / 10000;
      result = '${man.toStringAsFixed(1).replaceAll(RegExp(r'\.?0+$'), '')}만';
    } else {
      return format(number);
    }

    return isNegative ? '-$result' : result;
  }

  /// 고정 소수점 자릿수
  /// 
  /// [number] 숫자
  /// [decimals] 소수점 자릿수
  static String fixed(double number, int decimals) {
    return number.toStringAsFixed(decimals);
  }

  /// 소수점 절사
  /// 
  /// [number] 숫자
  /// [decimals] 소수점 자릿수
  static String truncate(double number, int decimals) {
    final multiplier = pow(10, decimals);
    return ((number * multiplier).truncate() / multiplier).toStringAsFixed(decimals);
  }
}

