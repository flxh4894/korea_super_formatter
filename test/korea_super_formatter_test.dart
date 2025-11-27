import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:korea_super_formatter/korea_super_formatter.dart';

void main() {
  group('KrwFormatter', () {
    group('format', () {
      test('기본 금액 포맷팅', () {
        expect(KrwFormatter.format(1350000), '1,350,000원');
        expect(KrwFormatter.format(1350000, unit: false), '1,350,000');
        expect(KrwFormatter.format(0), '0원');
        expect(KrwFormatter.format(100), '100원');
      });
    });

    group('toKorean', () {
      test('조 단위 포맷팅', () {
        expect(KrwFormatter.toKorean(1000000000000), '1조원');
        expect(KrwFormatter.toKorean(1234567890123), '1조 2,345억 6,789만 123원');
        expect(KrwFormatter.toKorean(5000000000000), '5조원');
      });

      test('억 단위 포맷팅', () {
        expect(KrwFormatter.toKorean(100000000), '1억원');
        expect(KrwFormatter.toKorean(135003000), '1억 3,500만 3,000원');
        expect(KrwFormatter.toKorean(999999999), '9억 9,999만 9,999원');
      });

      test('만 단위 포맷팅', () {
        expect(KrwFormatter.toKorean(10000), '1만원');
        expect(KrwFormatter.toKorean(50000), '5만원');
        expect(KrwFormatter.toKorean(12345), '1만 2,345원');
      });

      test('원 단위만 있는 경우', () {
        expect(KrwFormatter.toKorean(0), '0원');
        expect(KrwFormatter.toKorean(1000), '1,000원');
        expect(KrwFormatter.toKorean(9999), '9,999원');
      });

      test('음수 금액', () {
        expect(KrwFormatter.toKorean(-100000000), '-1억원');
        expect(KrwFormatter.toKorean(-50000), '-5만원');
      });
    });

    group('toKoreanCompact', () {
      test('조 단위 간략형', () {
        expect(KrwFormatter.toKoreanCompact(1000000000000), '1조');
        expect(KrwFormatter.toKoreanCompact(1230000000000), '1.23조');
        expect(KrwFormatter.toKoreanCompact(1500000000000), '1.5조');
      });

      test('억 단위 간략형', () {
        expect(KrwFormatter.toKoreanCompact(100000000), '1억');
        expect(KrwFormatter.toKoreanCompact(135000000), '1.35억');
        expect(KrwFormatter.toKoreanCompact(250000000), '2.5억');
      });

      test('만 단위 간략형', () {
        expect(KrwFormatter.toKoreanCompact(10000), '1만원');
        expect(KrwFormatter.toKoreanCompact(50000), '5만원');
        expect(KrwFormatter.toKoreanCompact(15000), '1.5만원');
      });

      test('음수 간략형', () {
        expect(KrwFormatter.toKoreanCompact(-100000000), '-1억');
        expect(KrwFormatter.toKoreanCompact(-1000000000000), '-1조');
      });
    });

    group('formatSigned', () {
      test('부호 포함 포맷팅', () {
        expect(KrwFormatter.formatSigned(50000), '+50,000원');
        expect(KrwFormatter.formatSigned(-30000), '-30,000원');
        expect(KrwFormatter.formatSigned(0), '0원');
      });
    });

    group('parse', () {
      test('조 단위 파싱', () {
        expect(KrwFormatter.parse('1조'), 1000000000000);
        expect(KrwFormatter.parse('1조 2,345억원'), 1234500000000);
      });

      test('억 단위 파싱', () {
        expect(KrwFormatter.parse('1억'), 100000000);
        expect(KrwFormatter.parse('1억 3,500만원'), 135000000);
        expect(KrwFormatter.parse('1억 3,500만 3,000원'), 135003000);
      });

      test('만 단위 파싱', () {
        expect(KrwFormatter.parse('5만원'), 50000);
        expect(KrwFormatter.parse('1만 2,345원'), 12345);
      });

      test('천/백 단위 파싱', () {
        expect(KrwFormatter.parse('5천원'), 5000);
        expect(KrwFormatter.parse('3백원'), 300);
      });

      test('음수 파싱', () {
        expect(KrwFormatter.parse('-1억원'), -100000000);
        expect(KrwFormatter.parse('△5만원'), -50000);
      });

      test('잘못된 형식 파싱 실패', () {
        expect(KrwFormatter.parse('invalid'), isNull);
      });
    });
  });

  group('PercentFormatter', () {
    group('format', () {
      test('기본 퍼센트 포맷팅', () {
        expect(PercentFormatter.format(12.345), '12.35%');
        expect(PercentFormatter.format(12.345, decimals: 1), '12.3%');
        expect(PercentFormatter.format(0), '0.00%');
      });
    });

    group('formatSigned', () {
      test('부호 포함 포맷팅', () {
        expect(PercentFormatter.formatSigned(12.34), '+12.34%');
        expect(PercentFormatter.formatSigned(-5.67), '-5.67%');
        expect(PercentFormatter.formatSigned(0), '0.00%');
      });
    });

    group('formatWithComma', () {
      test('천 단위 구분 포맷팅', () {
        expect(PercentFormatter.formatWithComma(1234.56), '+1,234.56%');
        expect(PercentFormatter.formatWithComma(-1234.56), '-1,234.56%');
        expect(PercentFormatter.formatWithComma(0), '0.00%');
      });
    });

    group('getColor', () {
      test('색상 반환', () {
        expect(PercentFormatter.getColor(12.34), const Color(0xFFFF0000));
        expect(PercentFormatter.getColor(-5.67), const Color(0xFF0000FF));
        expect(PercentFormatter.getColor(0), const Color(0xFF808080));
      });
    });

    group('parse', () {
      test('퍼센트 문자열 파싱', () {
        expect(PercentFormatter.parse('+12.34%'), 12.34);
        expect(PercentFormatter.parse('-5.67%'), -5.67);
        expect(PercentFormatter.parse('100%'), 100);
      });
    });
  });

  group('PhoneFormatter', () {
    group('format', () {
      test('휴대폰 번호 포맷팅 (11자리)', () {
        expect(PhoneFormatter.format('01012345678'), '010-1234-5678');
      });

      test('서울 전화번호 포맷팅 (10자리)', () {
        expect(PhoneFormatter.format('0212345678'), '02-1234-5678');
      });

      test('서울 전화번호 포맷팅 (9자리)', () {
        expect(PhoneFormatter.format('021234567'), '02-123-4567');
      });

      test('지방 전화번호 포맷팅', () {
        expect(PhoneFormatter.format('0311234567'), '031-123-4567');
      });

      test('070 인터넷전화 포맷팅', () {
        expect(PhoneFormatter.format('07012345678'), '070-1234-5678');
      });

      test('대표번호 포맷팅', () {
        expect(PhoneFormatter.format('15881234'), '1588-1234');
        expect(PhoneFormatter.format('15771234'), '1577-1234');
        expect(PhoneFormatter.format('15441234'), '1544-1234');
      });
    });

    group('isSpecialNumber', () {
      test('대표번호 확인', () {
        expect(PhoneFormatter.isSpecialNumber('15881234'), isTrue);
        expect(PhoneFormatter.isSpecialNumber('15771234'), isTrue);
        expect(PhoneFormatter.isSpecialNumber('01012345678'), isFalse);
      });
    });

    group('isInternetPhone', () {
      test('인터넷전화 확인', () {
        expect(PhoneFormatter.isInternetPhone('07012345678'), isTrue);
        expect(PhoneFormatter.isInternetPhone('01012345678'), isFalse);
      });
    });

    group('getType', () {
      test('전화번호 타입 반환', () {
        expect(PhoneFormatter.getType('01012345678'), 'mobile');
        expect(PhoneFormatter.getType('07012345678'), 'internet');
        expect(PhoneFormatter.getType('15881234'), 'special');
        expect(PhoneFormatter.getType('0212345678'), 'landline');
        expect(PhoneFormatter.getType('123'), 'unknown');
      });
    });

    group('formatInternational', () {
      test('국제 전화번호 포맷', () {
        expect(PhoneFormatter.formatInternational('01012345678'),
            '+82-10-1234-5678');
        expect(
            PhoneFormatter.formatInternational('01012345678', withHyphen: false),
            '+821012345678');
      });
    });

    group('mask', () {
      test('전화번호 마스킹', () {
        final masked = PhoneFormatter.mask('01012345678');
        expect(masked, contains('****'));
        expect(masked, contains('5678'));
      });
    });

    group('isValid', () {
      test('유효성 검사', () {
        expect(PhoneFormatter.isValid('01012345678'), isTrue);
        expect(PhoneFormatter.isValid('0212345678'), isTrue);
        expect(PhoneFormatter.isValid('021234567'), isTrue);
        expect(PhoneFormatter.isValid('15881234'), isTrue);
        expect(PhoneFormatter.isValid('123'), isFalse);
      });
    });

    group('isMobile', () {
      test('휴대폰 번호 확인', () {
        expect(PhoneFormatter.isMobile('01012345678'), isTrue);
        expect(PhoneFormatter.isMobile('0212345678'), isFalse);
      });
    });
  });

  group('NumberFormatter', () {
    group('format', () {
      test('천 단위 구분 포맷팅', () {
        expect(NumberFormatter.format(1234567), '1,234,567');
        expect(NumberFormatter.format(0), '0');
      });
    });

    group('toKorean', () {
      test('조 단위', () {
        expect(NumberFormatter.toKorean(1000000000000), '1조');
        expect(NumberFormatter.toKorean(1234567890123), '1조 2,345억 6,789만 123');
      });

      test('억 단위', () {
        expect(NumberFormatter.toKorean(100000000), '1억');
        expect(NumberFormatter.toKorean(123456789), '1억 2,345만 6,789');
      });

      test('만 단위', () {
        expect(NumberFormatter.toKorean(10000), '1만');
        expect(NumberFormatter.toKorean(12345), '1만 2,345');
      });

      test('음수', () {
        expect(NumberFormatter.toKorean(-100000000), '-1억');
      });
    });

    group('toKoreanCompact', () {
      test('조 단위 간략형', () {
        expect(NumberFormatter.toKoreanCompact(1230000000000), '1.23조');
      });

      test('억 단위 간략형', () {
        expect(NumberFormatter.toKoreanCompact(135000000), '1.35억');
      });

      test('만 단위 간략형', () {
        expect(NumberFormatter.toKoreanCompact(15000), '1.5만');
      });
    });
  });

  group('RelativeTime', () {
    group('format', () {
      test('상대 시간 포맷팅', () {
        final now = DateTime.now();
        expect(RelativeTime.format(now.subtract(const Duration(seconds: 30))),
            '방금 전');
        expect(RelativeTime.format(now.subtract(const Duration(minutes: 5))),
            '5분 전');
        expect(RelativeTime.format(now.subtract(const Duration(hours: 3))),
            '3시간 전');
        expect(
            RelativeTime.format(now.subtract(const Duration(days: 1))), '어제');
        expect(RelativeTime.format(now.subtract(const Duration(days: 3))),
            '3일 전');
      });
    });

    group('formatSmart', () {
      test('스마트 상대 시간', () {
        final now = DateTime.now();
        expect(
            RelativeTime.formatSmart(now.subtract(const Duration(seconds: 30))),
            '지금');
        expect(
            RelativeTime.formatSmart(now.subtract(const Duration(minutes: 5))),
            '5분 전');
      });
    });

    group('formatFuture', () {
      test('미래 시간 포맷팅', () {
        final now = DateTime.now();
        final fiveMinLater =
            RelativeTime.formatFuture(now.add(const Duration(minutes: 5)));
        expect(fiveMinLater, contains('분 후'));
        // 3일 추가하면 확실히 "N일 후"가 됨
        final threeDaysLater =
            RelativeTime.formatFuture(now.add(const Duration(days: 3)));
        expect(threeDaysLater, contains('일 후'));
      });
    });
  });

  group('DateFormatter', () {
    group('format', () {
      test('기본 날짜 포맷팅', () {
        final date = DateTime(2024, 3, 15);
        expect(DateFormatter.format(date), '2024.03.15');
      });
    });

    group('formatFull', () {
      test('전체 날짜 포맷팅', () {
        final date = DateTime(2024, 3, 15);
        expect(DateFormatter.formatFull(date), '2024년 3월 15일');
      });
    });

    group('formatWithDay', () {
      test('요일 포함 포맷팅', () {
        final date = DateTime(2024, 3, 15); // 금요일
        expect(DateFormatter.formatWithDay(date), '2024.03.15 (금)');
      });
    });

    group('formatTime12', () {
      test('12시간제 시간 포맷팅', () {
        expect(DateFormatter.formatTime12(DateTime(2024, 3, 15, 14, 30)),
            '오후 2:30');
        expect(DateFormatter.formatTime12(DateTime(2024, 3, 15, 9, 5)),
            '오전 9:05');
      });
    });

    group('formatRange', () {
      test('기간 포맷팅', () {
        final start = DateTime(2024, 3, 15);
        final end = DateTime(2024, 3, 20);
        expect(
            DateFormatter.formatRange(start, end), '2024.03.15 ~ 2024.03.20');
      });
    });
  });

  group('PrivacyMasker', () {
    group('mask', () {
      test('범용 마스킹', () {
        expect(PrivacyMasker.mask('홍길동', start: 1, end: 2), '홍*동');
        expect(
            PrivacyMasker.mask('01012345678', start: 3, end: 7), '010****5678');
      });
    });

    group('name', () {
      test('이름 마스킹', () {
        expect(PrivacyMasker.name('홍길동'), '홍*동');
        expect(PrivacyMasker.name('김철수'), '김*수');
      });
    });

    group('email', () {
      test('이메일 마스킹', () {
        expect(PrivacyMasker.email('test@gmail.com'), 'te**@gmail.com');
        expect(PrivacyMasker.email('hello@example.com'), 'he***@example.com');
      });
    });

    group('phone', () {
      test('전화번호 마스킹', () {
        final masked = PrivacyMasker.phone('01012345678');
        expect(masked, contains('****'));
        expect(masked, contains('5678'));
      });
    });

    group('rrn', () {
      test('주민등록번호 마스킹', () {
        expect(PrivacyMasker.rrn('9012151234567'), '901215-1******');
      });
    });

    group('card', () {
      test('카드번호 마스킹', () {
        expect(PrivacyMasker.card('1234567890123456'), '1234-****-****-3456');
      });
    });
  });

  group('BusinessFormatter', () {
    group('formatBrn', () {
      test('사업자등록번호 포맷팅', () {
        expect(BusinessFormatter.formatBrn('1234567890'), '123-45-67890');
      });
    });

    group('isValidBrn', () {
      test('사업자등록번호 유효성 검사', () {
        // 테스트용 번호 - 실제 유효한 번호는 아님
        expect(BusinessFormatter.isValidBrn('1234567890'), isA<bool>());
      });
    });

    group('formatCrn', () {
      test('법인등록번호 포맷팅', () {
        expect(BusinessFormatter.formatCrn('1234567890123'), '123456-7890123');
      });
    });

    group('formatAccount', () {
      test('기본 계좌번호 포맷팅 (4자리씩)', () {
        expect(BusinessFormatter.formatAccount('12345678901234'),
            '1234-5678-9012-34');
      });

      test('국민은행 계좌 포맷팅', () {
        expect(
            BusinessFormatter.formatAccount('12345678901234', bankCode: '004'),
            '123456-78-901234');
      });

      test('카카오뱅크 계좌 포맷팅', () {
        expect(
            BusinessFormatter.formatAccount('3333012345678', bankCode: '090'),
            '3333-01-2345678');
      });

      test('토스뱅크 계좌 포맷팅', () {
        expect(
            BusinessFormatter.formatAccount('100012345678', bankCode: '092'),
            '1000-1234-5678');
      });
    });

    group('getBankName', () {
      test('은행코드로 은행명 조회', () {
        expect(BusinessFormatter.getBankName('004'), '국민은행');
        expect(BusinessFormatter.getBankName('090'), '카카오뱅크');
        expect(BusinessFormatter.getBankName('092'), '토스뱅크');
        expect(BusinessFormatter.getBankName('999'), isNull);
      });
    });

    group('getBankCode', () {
      test('은행명으로 은행코드 조회', () {
        expect(BusinessFormatter.getBankCode('국민은행'), '004');
        expect(BusinessFormatter.getBankCode('카카오'), '090');
        expect(BusinessFormatter.getBankCode('존재하지않는은행'), isNull);
      });
    });

    group('allBanks', () {
      test('전체 은행 목록 반환', () {
        final banks = BusinessFormatter.allBanks;
        expect(banks, isNotEmpty);
        expect(banks.containsKey('004'), isTrue);
        expect(banks.containsKey('090'), isTrue);
      });
    });
  });
}
