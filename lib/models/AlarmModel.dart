// 闹钟数据模型 - 极简，只存小时和分钟
class Alarm {
  final int id;
  final int hour;
  final int minute;
  bool isEnabled; // 是否开启

  Alarm({
    required this.id,
    required this.hour,
    required this.minute,
    required this.isEnabled,
  });

  String get formattedTime {
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  String get amPm {
    return hour < 12 ? '上午' : '下午';
  }
}