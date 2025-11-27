/// 사업자등록번호 포맷터
class BusinessFormatter {
  BusinessFormatter._();

  /// 사업자등록번호 포맷팅
  /// 
  /// [brn] 사업자등록번호 (하이픈 포함/미포함 모두 가능)
  /// 반환: "123-45-67890"
  static String formatBrn(String brn) {
    final digits = brn.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 10) return brn;
    return '${digits.substring(0, 3)}-${digits.substring(3, 5)}-${digits.substring(5)}';
  }

  /// 사업자등록번호 유효성 검사 (국세청 공식 알고리즘)
  /// 
  /// [brn] 사업자등록번호
  /// 반환: true (유효) / false (무효)
  static bool isValidBrn(String brn) {
    final digits = brn.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 10) return false;

    // 가중치 배열
    const weights = [1, 3, 7, 1, 3, 7, 1, 3, 5];

    int sum = 0;
    for (int i = 0; i < 9; i++) {
      sum += int.parse(digits[i]) * weights[i];
    }

    // 9번째 자리 특별 처리 (5를 곱한 후 10으로 나눈 몫을 더함)
    sum += (int.parse(digits[8]) * 5) ~/ 10;

    // 체크 디지트 계산
    final checkDigit = (10 - (sum % 10)) % 10;

    return checkDigit == int.parse(digits[9]);
  }

  /// 법인등록번호 포맷팅
  /// 
  /// [crn] 법인등록번호 (하이픈 포함/미포함 모두 가능)
  /// 반환: "123456-7890123"
  static String formatCrn(String crn) {
    final digits = crn.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 13) return crn;
    return '${digits.substring(0, 6)}-${digits.substring(6)}';
  }

  /// 법인등록번호 유효성 검사
  /// 
  /// [crn] 법인등록번호
  /// 반환: true (유효) / false (무효)
  static bool isValidCrn(String crn) {
    final digits = crn.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 13) return false;

    const weights = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2];

    int sum = 0;
    for (int i = 0; i < 12; i++) {
      int product = int.parse(digits[i]) * weights[i];
      sum += (product ~/ 10) + (product % 10);
    }

    final checkDigit = (10 - (sum % 10)) % 10;
    return checkDigit == int.parse(digits[12]);
  }

  /// 은행 코드 → 은행명 매핑
  static const _bankNames = {
    '004': '국민은행',
    '088': 'KB국민은행',
    '003': '기업은행',
    '011': '농협은행',
    '012': '지역농축협',
    '020': '우리은행',
    '081': 'KEB하나은행',
    '027': '씨티은행',
    '023': 'SC제일은행',
    '039': '경남은행',
    '034': '광주은행',
    '031': '대구은행',
    '032': '부산은행',
    '045': '새마을금고',
    '064': '산림조합',
    '002': '산업은행',
    '007': '수협은행',
    '048': '신협',
    '037': '전북은행',
    '035': '제주은행',
    '090': '카카오뱅크',
    '092': '토스뱅크',
    '089': '케이뱅크',
  };

  /// 은행별 계좌번호 포맷 정의
  /// 형식: [자릿수1, 자릿수2, ...]
  static const _bankAccountFormats = {
    // 국민은행: 6-2-6 (14자리) 또는 3-2-4-3 (12자리)
    '004': [
      [6, 2, 6],
      [3, 2, 4, 3],
    ],
    '088': [
      [6, 2, 6],
      [3, 2, 4, 3],
    ],
    // 기업은행: 3-6-2-3 (14자리)
    '003': [
      [3, 6, 2, 3],
    ],
    // 농협은행: 3-4-4-2 (13자리) 또는 3-6-2-2 (13자리)
    '011': [
      [3, 4, 4, 2],
      [3, 6, 2, 2],
    ],
    '012': [
      [3, 4, 4, 2],
    ],
    // 우리은행: 4-3-6 (13자리)
    '020': [
      [4, 3, 6],
    ],
    // 하나은행: 3-6-5 (14자리)
    '081': [
      [3, 6, 5],
    ],
    // 신한은행 (KB): 3-3-6 (12자리) 또는 3-2-6-1 (12자리)
    '088_shinhan': [
      [3, 3, 6],
      [3, 2, 6, 1],
    ],
    // 카카오뱅크: 4-2-7 (13자리)
    '090': [
      [4, 2, 7],
    ],
    // 토스뱅크: 4-4-4 (12자리)
    '092': [
      [4, 4, 4],
    ],
    // 케이뱅크: 3-3-6 (12자리)
    '089': [
      [3, 3, 6],
    ],
  };

  /// 계좌번호 포맷팅
  ///
  /// [account] 계좌번호
  /// [bankCode] 은행코드 (예: '004' 국민은행)
  ///
  /// 은행코드가 주어지면 해당 은행 포맷 적용, 없으면 기본 포맷
  static String formatAccount(
    String account, {
    String? bankCode,
  }) {
    final digits = account.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return account;

    // 은행코드가 주어진 경우 해당 은행 포맷 적용
    if (bankCode != null && _bankAccountFormats.containsKey(bankCode)) {
      final formats = _bankAccountFormats[bankCode]!;
      for (final format in formats) {
        final totalLength = format.reduce((a, b) => a + b);
        if (digits.length == totalLength) {
          return _applyFormat(digits, format);
        }
      }
    }

    // 기본 포맷 (4자리씩 구분)
    return _defaultAccountFormat(digits);
  }

  /// 포맷 적용 헬퍼
  static String _applyFormat(String digits, List<int> format) {
    final parts = <String>[];
    int offset = 0;
    for (final length in format) {
      if (offset + length <= digits.length) {
        parts.add(digits.substring(offset, offset + length));
        offset += length;
      }
    }
    return parts.join('-');
  }

  /// 기본 계좌번호 포맷 (4자리씩)
  static String _defaultAccountFormat(String digits) {
    if (digits.length <= 4) return digits;

    final parts = <String>[];
    for (int i = 0; i < digits.length; i += 4) {
      final end = (i + 4 > digits.length) ? digits.length : i + 4;
      parts.add(digits.substring(i, end));
    }
    return parts.join('-');
  }

  /// 은행코드로 은행명 조회
  ///
  /// [bankCode] 은행코드
  static String? getBankName(String bankCode) {
    return _bankNames[bankCode];
  }

  /// 은행명으로 은행코드 조회
  ///
  /// [bankName] 은행명
  static String? getBankCode(String bankName) {
    for (final entry in _bankNames.entries) {
      if (entry.value == bankName || entry.value.contains(bankName)) {
        return entry.key;
      }
    }
    return null;
  }

  /// 모든 은행 목록 반환
  static Map<String, String> get allBanks => Map.unmodifiable(_bankNames);
}

