import 'package:intl/intl.dart';

/// 날짜 포맷터
class DateFormatter {
  DateFormatter._();

  /// 기본 날짜 포맷팅 (YYYY.MM.DD)
  /// 
  /// [date] 날짜
  static String format(DateTime date) {
    return DateFormat('yyyy.MM.dd').format(date);
  }

  /// 전체 날짜 포맷팅 (YYYY년 M월 D일)
  /// 
  /// [date] 날짜
  static String formatFull(DateTime date) {
    return DateFormat('yyyy년 M월 d일').format(date);
  }

  /// 간략형 날짜 포맷팅 (YY.MM.DD)
  /// 
  /// [date] 날짜
  static String formatCompact(DateTime date) {
    return DateFormat('yy.MM.dd').format(date);
  }

  /// 요일 포함 날짜 포맷팅
  /// 
  /// [date] 날짜
  static String formatWithDay(DateTime date) {
    final dayNames = ['일', '월', '화', '수', '목', '금', '토'];
    final dayName = dayNames[date.weekday % 7];
    return '${format(date)} ($dayName)';
  }

  /// 요일 포함 전체 날짜 포맷팅
  /// 
  /// [date] 날짜
  static String formatFullWithDay(DateTime date) {
    final dayNames = ['일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일'];
    final dayName = dayNames[date.weekday % 7];
    return '${formatFull(date)} $dayName';
  }

  /// 날짜+시간 포맷팅
  /// 
  /// [dateTime] 날짜/시간
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('yyyy.MM.dd HH:mm').format(dateTime);
  }

  /// 시간 포맷팅 (24시간제)
  /// 
  /// [dateTime] 날짜/시간
  static String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  /// 시간 포맷팅 (12시간제)
  /// 
  /// [dateTime] 날짜/시간
  static String formatTime12(DateTime dateTime) {
    final hour = dateTime.hour;
    final period = hour < 12 ? '오전' : '오후';
    final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    return '$period $hour12:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  /// 기간 포맷팅
  /// 
  /// [start] 시작 날짜
  /// [end] 종료 날짜
  static String formatRange(DateTime start, DateTime end) {
    return '${format(start)} ~ ${format(end)}';
  }

  /// 기간 포맷팅 (같은 달인 경우)
  /// 
  /// [start] 시작 날짜
  /// [end] 종료 날짜
  static String formatRangeCompact(DateTime start, DateTime end) {
    if (start.year == end.year && start.month == end.month) {
      return '${start.day}일 ~ ${end.day}일';
    }
    return formatRange(start, end);
  }

  /// 문자열을 DateTime으로 파싱
  /// 
  /// [dateTimeStr] "YYYY.MM.DD HH:mm" 또는 "YYYY.MM.DD" 형식
  static DateTime? parse(String dateTimeStr) {
    try {
      return DateFormat('yyyy.MM.dd HH:mm').parse(dateTimeStr);
    } catch (e) {
      try {
        return DateFormat('yyyy.MM.dd').parse(dateTimeStr);
      } catch (e) {
        try {
          final time = DateFormat('HH:mm').parse(dateTimeStr);
          final now = DateTime.now();
          return DateTime(now.year, now.month, now.day, time.hour, time.minute);
        } catch (e) {
          return null;
        }
      }
    }
  }
}

