import 'phone_formatter.dart';

/// 개인정보 마스킹 유틸리티
class PrivacyMasker {
  PrivacyMasker._();

  /// 범용 마스킹
  /// 
  /// [value] 마스킹할 문자열
  /// [start] 마스킹 시작 인덱스 (0부터, 기본: 자동)
  /// [end] 마스킹 끝 인덱스 (exclusive, 기본: 자동)
  /// [maskChar] 마스킹 문자 (기본: '*')
  /// 
  /// 기본값: 가운데 마스킹 (앞 1/3, 뒤 1/3 유지)
  static String mask(
    String value, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    if (value.isEmpty) return value;

    // 기본값: 가운데 마스킹 (앞 1/3, 뒤 1/3 유지)
    final len = value.length;
    final defaultStart = (len / 3).ceil();
    final defaultEnd = len - (len / 3).floor();

    final s = start ?? defaultStart;
    final e = end ?? defaultEnd;

    // 범위 검증
    if (s < 0 || e > len || s >= e) return value;

    return value.substring(0, s) +
        maskChar * (e - s) +
        value.substring(e);
  }

  /// 이름 마스킹
  /// 
  /// [name] 이름
  /// [start] 마스킹 시작 인덱스 (기본: 1)
  /// [end] 마스킹 끝 인덱스 (기본: name.length - 1)
  /// [maskChar] 마스킹 문자 (기본: '*')
  static String name(
    String name, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    if (name.isEmpty) return name;
    final len = name.length;
    final defaultStart = len > 2 ? 1 : 0;
    final defaultEnd = len > 2 ? len - 1 : len;
    return mask(name, start: start ?? defaultStart, end: end ?? defaultEnd, maskChar: maskChar);
  }

  /// 이메일 마스킹
  /// 
  /// [email] 이메일 주소
  /// [start] 마스킹 시작 인덱스 (기본: 2)
  /// [end] 마스킹 끝 인덱스 (기본: @ 앞까지)
  /// [maskChar] 마스킹 문자 (기본: '*')
  static String email(
    String email, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    if (!email.contains('@')) return mask(email, start: start, end: end, maskChar: maskChar);

    final atIndex = email.indexOf('@');
    final defaultStart = 2;
    final defaultEnd = atIndex;

    return mask(
      email,
      start: start ?? defaultStart,
      end: end ?? defaultEnd,
      maskChar: maskChar,
    );
  }

  /// 전화번호 마스킹
  /// 
  /// [phone] 전화번호
  /// [start] 마스킹 시작 인덱스 (기본: 3)
  /// [end] 마스킹 끝 인덱스 (기본: 7)
  /// [maskChar] 마스킹 문자 (기본: '*')
  static String phone(
    String phone, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return phone;

    final defaultStart = digits.length == 11 ? 3 : 2;
    final defaultEnd = digits.length == 11 ? 7 : 6;

    final masked = mask(
      digits,
      start: start ?? defaultStart,
      end: end ?? defaultEnd,
      maskChar: maskChar,
    );

    // 포맷팅 적용
    return PhoneFormatter.format(masked);
  }

  /// 주민등록번호 마스킹
  ///
  /// [rrn] 주민등록번호
  /// [start] 마스킹 시작 인덱스 (기본: 7 - 뒷자리 첫번째부터)
  /// [end] 마스킹 끝 인덱스 (기본: 13)
  /// [maskChar] 마스킹 문자 (기본: '*')
  ///
  /// 기본 결과: "901215-1******" (뒷자리 첫번째는 성별코드로 유지)
  static String rrn(
    String rrn, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    final digits = rrn.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 13) return rrn;

    // 기본값: 뒷자리 첫번째(성별코드) 제외하고 마스킹
    // 인덱스 7부터 13까지 마스킹 (901215-1****** 형태)
    const defaultStart = 7;
    const defaultEnd = 13;

    final masked = mask(
      digits,
      start: start ?? defaultStart,
      end: end ?? defaultEnd,
      maskChar: maskChar,
    );

    // 하이픈 추가 (6자리-7자리 형식)
    if (masked.length >= 6) {
      return '${masked.substring(0, 6)}-${masked.substring(6)}';
    }
    return masked;
  }

  /// 계좌번호 마스킹
  /// 
  /// [account] 계좌번호
  /// [start] 마스킹 시작 인덱스 (기본: 중간)
  /// [end] 마스킹 끝 인덱스 (기본: 중간)
  /// [maskChar] 마스킹 문자 (기본: '*')
  static String account(
    String account, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    final digits = account.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return account;

    final len = digits.length;
    final defaultStart = (len / 3).ceil();
    final defaultEnd = len - (len / 3).floor();

    return mask(
      digits,
      start: start ?? defaultStart,
      end: end ?? defaultEnd,
      maskChar: maskChar,
    );
  }

  /// 카드번호 마스킹
  /// 
  /// [card] 카드번호
  /// [start] 마스킹 시작 인덱스 (기본: 4)
  /// [end] 마스킹 끝 인덱스 (기본: 12)
  /// [maskChar] 마스킹 문자 (기본: '*')
  static String card(
    String card, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    final digits = card.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 16) return card;

    const defaultStart = 4;
    const defaultEnd = 12;

    final masked = mask(
      digits,
      start: start ?? defaultStart,
      end: end ?? defaultEnd,
      maskChar: maskChar,
    );

    // 하이픈 추가 (4-4-4-4 형식)
    if (masked.length == 16) {
      return '${masked.substring(0, 4)}-${masked.substring(4, 8)}-${masked.substring(8, 12)}-${masked.substring(12)}';
    }
    return masked;
  }
}

