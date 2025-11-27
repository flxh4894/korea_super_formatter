/// 전화번호 포맷터
class PhoneFormatter {
  PhoneFormatter._();

  /// 대표번호 prefix 목록 (1588, 1577, 1544, 1566, 1600, 1670, 1899 등)
  static const _specialPrefixes = [
    '1588',
    '1577',
    '1544',
    '1566',
    '1600',
    '1670',
    '1899',
    '1800',
    '1811',
    '1833',
    '1855',
    '1877',
    '1522',
    '1533',
    '1599',
    '1644',
    '1661',
    '1688',
    '1666',
  ];

  /// 전화번호 포맷팅
  ///
  /// [phone] 전화번호 문자열
  /// 자동으로 휴대폰(11자리), 일반전화(10자리), 대표번호(8자리), 인터넷전화(070) 형식으로 변환
  static String format(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');

    // 대표번호 (8자리: 1588-1234)
    if (digits.length == 8 && _isSpecialNumber(digits)) {
      return '${digits.substring(0, 4)}-${digits.substring(4, 8)}';
    }

    // 휴대폰 또는 070 인터넷전화 (11자리)
    if (digits.length == 11) {
      // 010, 070 등: 010-1234-5678, 070-1234-5678
      return '${digits.substring(0, 3)}-${digits.substring(3, 7)}-${digits.substring(7, 11)}';
    }

    // 일반전화 (10자리)
    if (digits.length == 10) {
      if (digits.startsWith('02')) {
        // 서울: 02-1234-5678
        return '${digits.substring(0, 2)}-${digits.substring(2, 6)}-${digits.substring(6, 10)}';
      } else {
        // 지방: 031-123-4567
        return '${digits.substring(0, 3)}-${digits.substring(3, 6)}-${digits.substring(6, 10)}';
      }
    }

    // 서울 9자리 (02-123-4567)
    if (digits.length == 9 && digits.startsWith('02')) {
      return '${digits.substring(0, 2)}-${digits.substring(2, 5)}-${digits.substring(5, 9)}';
    }

    return phone;
  }

  /// 대표번호인지 확인
  static bool _isSpecialNumber(String digits) {
    if (digits.length < 4) return false;
    final prefix = digits.substring(0, 4);
    return _specialPrefixes.contains(prefix);
  }

  /// 대표번호 여부 확인
  ///
  /// [phone] 전화번호
  static bool isSpecialNumber(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 8 && _isSpecialNumber(digits);
  }

  /// 인터넷전화(070) 여부 확인
  ///
  /// [phone] 전화번호
  static bool isInternetPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 11 && digits.startsWith('070');
  }

  /// 전화번호 타입 반환
  ///
  /// [phone] 전화번호
  /// 반환: 'mobile', 'landline', 'special', 'internet', 'unknown'
  static String getType(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length == 8 && _isSpecialNumber(digits)) {
      return 'special';
    }
    if (digits.length == 11) {
      if (digits.startsWith('010')) return 'mobile';
      if (digits.startsWith('070')) return 'internet';
    }
    if (digits.length == 9 || digits.length == 10) {
      return 'landline';
    }
    return 'unknown';
  }

  /// 국제 전화번호 포맷 (+82)
  ///
  /// [phone] 전화번호
  /// [withHyphen] 하이픈 포함 여부 (기본: true)
  static String formatInternational(String phone, {bool withHyphen = true}) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty || !digits.startsWith('0')) return phone;

    // 앞의 0 제거하고 +82 추가
    final withoutZero = digits.substring(1);

    if (withHyphen) {
      final formatted = format(phone);
      final parts = formatted.split('-');
      if (parts.isNotEmpty && parts[0].startsWith('0')) {
        parts[0] = '+82-${parts[0].substring(1)}';
        return parts.join('-');
      }
    }

    return '+82$withoutZero';
  }

  /// 전화번호 마스킹
  /// 
  /// [phone] 전화번호
  /// [start] 마스킹 시작 인덱스 (기본: 3)
  /// [end] 마스킹 끝 인덱스 (기본: 7)
  /// [maskChar] 마스킹 문자 (기본: '*')
  static String mask(
    String phone, {
    int? start,
    int? end,
    String maskChar = '*',
  }) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return phone;

    // 기본값: 중간 4자리 마스킹 (010-****-5678)
    final defaultStart = digits.length == 11 ? 3 : 2;
    final defaultEnd = digits.length == 11 ? 7 : 6;

    final s = start ?? defaultStart;
    final e = end ?? defaultEnd;

    if (s < 0 || e > digits.length || s >= e) return phone;

    final masked = digits.substring(0, s) +
        maskChar * (e - s) +
        digits.substring(e);

    // 포맷팅 적용
    return format(masked);
  }

  /// 부분 마스킹 (앞뒤 일부만 표시)
  /// 
  /// [phone] 전화번호
  /// [keepStart] 앞에서 유지할 자릿수 (기본: 3)
  /// [keepEnd] 뒤에서 유지할 자릿수 (기본: 4)
  static String maskPartial(
    String phone, {
    int keepStart = 3,
    int keepEnd = 4,
  }) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length <= keepStart + keepEnd) return phone;

    final start = digits.substring(0, keepStart);
    final end = digits.substring(digits.length - keepEnd);
    final masked = '$start-${'*' * (digits.length - keepStart - keepEnd)}-$end';

    return masked;
  }

  /// 전화번호 유효성 검사
  ///
  /// [phone] 전화번호
  static bool isValid(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');

    // 대표번호 (8자리)
    if (digits.length == 8 && _isSpecialNumber(digits)) {
      return true;
    }
    // 서울 9자리
    if (digits.length == 9 && digits.startsWith('02')) {
      return true;
    }
    // 일반전화 10자리, 휴대폰/인터넷전화 11자리
    return digits.length == 10 || digits.length == 11;
  }

  /// 휴대폰 번호인지 확인
  /// 
  /// [phone] 전화번호
  static bool isMobile(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 11 && digits.startsWith('010');
  }

  /// 일반전화 번호인지 확인
  /// 
  /// [phone] 전화번호
  static bool isLandline(String phone) {
    final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
    return digits.length == 10 || (digits.length == 11 && !digits.startsWith('010'));
  }

  /// 숫자만 추출
  /// 
  /// [phone] 전화번호
  static String digits(String phone) {
    return phone.replaceAll(RegExp(r'[^0-9]'), '');
  }
}

