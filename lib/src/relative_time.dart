import 'package:intl/intl.dart';

/// 상대 시간 포맷터
class RelativeTime {
  RelativeTime._();

  /// 기본 상대 시간 포맷팅
  /// 
  /// [dateTime] 날짜/시간
  /// 반환: "5분 전", "3시간 전", "어제", "3일 전", "2주 전" 등
  static String format(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return '방금 전';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}분 전';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 7) {
      if (difference.inDays == 1) {
        return '어제';
      }
      return '${difference.inDays}일 전';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}주 전';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()}개월 전';
    } else {
      return '${(difference.inDays / 365).floor()}년 전';
    }
  }

  /// 스마트 상대 시간 포맷팅 (서비스 정책 기반)
  /// 
  /// 시간 표시 정책:
  /// 1. 0분~1분 미만: "지금"
  /// 2. 1분~59분 59초까지: "N분 전"
  /// 3. 60분 이상, 60분 단위로: "N시간 전"
  /// 4. 24시간 이상, 일 단위로 3일 전까지: "N일 전"
  /// 5. 그 이전: "N월 N일"
  /// 
  /// [dateTime] 날짜/시간
  /// [alwaysShowTime] 항상 시간 표시 여부
  static String formatSmart(DateTime dateTime, {bool alwaysShowTime = false}) {
    final now = DateTime.now();
    final timeDiff = now.difference(dateTime);

    // 1. 0분~1분 미만: 지금
    if (timeDiff.inSeconds < 60) {
      return '지금';
    }

    // 2. 1분~59분 59초까지: N분 전
    if (timeDiff.inMinutes < 60) {
      return '${timeDiff.inMinutes}분 전';
    }

    // 3. 60분 이상, 60분 단위로: N시간 전
    if (timeDiff.inHours < 24) {
      return '${timeDiff.inHours}시간 전';
    }

    // 4. 24시간 이상, 일 단위로 3일 전까지: N일 전
    if (timeDiff.inDays <= 3) {
      return '${timeDiff.inDays}일 전';
    }

    // 5. 그 이전: N월 N일
    return DateFormat('M월 d일').format(dateTime);
  }

  /// 짧은 형식 상대 시간
  /// 
  /// [dateTime] 날짜/시간
  /// 반환: "5분", "3시간", "3일" (단위 없음)
  static String formatShort(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return '방금';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}분';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}시간';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}일';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).floor()}주';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()}개월';
    } else {
      return '${(difference.inDays / 365).floor()}년';
    }
  }

  /// 미래 시간 포맷팅
  /// 
  /// [dateTime] 미래 날짜/시간
  /// 반환: "5분 후", "내일" 등
  static String formatFuture(DateTime dateTime) {
    final now = DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.inSeconds < 60) {
      return '곧';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}분 후';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}시간 후';
    } else if (difference.inDays == 1) {
      return '내일';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}일 후';
    } else {
      return DateFormat('M월 d일').format(dateTime);
    }
  }
}

