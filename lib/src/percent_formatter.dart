import 'package:flutter/material.dart';

/// 수익률/퍼센트 포맷터
class PercentFormatter {
  PercentFormatter._();

  /// 기본 퍼센트 포맷팅
  /// 
  /// [rate] 수익률 (예: 12.345)
  /// [decimals] 소수점 자릿수 (기본: 2)
  static String format(double rate, {int decimals = 2}) {
    final formatted = rate.toStringAsFixed(decimals);
    return '$formatted%';
  }

  /// 부호 포함 퍼센트 포맷팅 (수익률용)
  /// 
  /// [rate] 수익률 (양수/음수)
  /// [decimals] 소수점 자릿수 (기본: 2)
  static String formatSigned(double rate, {int decimals = 2}) {
    final absRate = rate.abs();
    final formatted = absRate.toStringAsFixed(decimals);
    
    if (rate > 0) {
      return '+$formatted%';
    } else if (rate < 0) {
      return '-$formatted%';
    } else {
      return '$formatted%';
    }
  }

  /// 천 단위 구분 포함 퍼센트 포맷팅
  ///
  /// [rate] 수익률
  /// [decimals] 소수점 자릿수 (기본: 2)
  static String formatWithComma(double rate, {int decimals = 2}) {
    final parts = rate.abs().toStringAsFixed(decimals).split('.');
    final integerPart = int.tryParse(parts[0]) ?? 0;
    final formattedInteger = integerPart.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]},',
    );

    if (rate > 0) {
      return '+$formattedInteger.${parts[1]}%';
    } else if (rate < 0) {
      return '-$formattedInteger.${parts[1]}%';
    } else {
      return '$formattedInteger.${parts[1]}%';
    }
  }

  /// 수익률에 따른 색상 반환
  /// 
  /// [rate] 수익률
  /// [upColor] 상승 색상 (기본: 빨강)
  /// [downColor] 하락 색상 (기본: 파랑)
  /// [neutralColor] 보합 색상 (기본: 회색)
  static Color getColor(
    double rate, {
    Color upColor = const Color(0xFFFF0000),
    Color downColor = const Color(0xFF0000FF),
    Color neutralColor = const Color(0xFF808080),
  }) {
    if (rate > 0) return upColor;
    if (rate < 0) return downColor;
    return neutralColor;
  }

  /// 퍼센트 문자열 파싱
  /// 
  /// [rateStr] "+12.34%" 또는 "-5.67%" 형식의 문자열
  /// 반환: 12.34 또는 -5.67
  static double? parse(String rateStr) {
    try {
      String cleaned = rateStr.replaceAll('+', '').replaceAll('%', '');
      cleaned = cleaned.replaceAll(',', '');
      return double.parse(cleaned);
    } catch (e) {
      return null;
    }
  }
}

