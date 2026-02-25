// 设置数据模型
class SettingsModel {
  String ringtone;           // 当前选择的系统铃声
  String? localRingtone;     // 当前选择的本地铃声（可为空）
  bool isVibrate;            // 是否振动
  int ringDuration;          // 响铃时长（分钟）
  int snoozeInterval;        // 再响间隔（分钟）

  SettingsModel({
    this.ringtone = '晨曦',
    this.localRingtone,
    this.isVibrate = true,
    this.ringDuration = 5,
    this.snoozeInterval = 5,
  });

  // 获取当前有效的铃声（优先返回本地铃声，如果没有则返回系统铃声）
  String get currentRingtone {
    return localRingtone ?? ringtone;
  }

  // 判断当前是否是本地铃声
  bool get isLocalRingtone {
    return localRingtone != null;
  }

  // 复制方法，方便更新
  SettingsModel copyWith({
    String? ringtone,
    String? localRingtone,
    bool? isVibrate,
    int? ringDuration,
    int? snoozeInterval,
    // 添加一个标记来清除本地铃声
    bool clearLocalRingtone = false,
  }) {
    return SettingsModel(
      ringtone: ringtone ?? this.ringtone,
      localRingtone: clearLocalRingtone ? null : (localRingtone ?? this.localRingtone),
      isVibrate: isVibrate ?? this.isVibrate,
      ringDuration: ringDuration ?? this.ringDuration,
      snoozeInterval: snoozeInterval ?? this.snoozeInterval,
    );
  }

  // 转换为Map，方便存储到数据库
  Map<String, dynamic> toMap() {
    return {
      'ringtone': ringtone,
      'localRingtone': localRingtone,
      'isVibrate': isVibrate ? 1 : 0,
      'ringDuration': ringDuration,
      'snoozeInterval': snoozeInterval,
    };
  }

  // 从Map创建对象，方便从数据库读取
  factory SettingsModel.fromMap(Map<String, dynamic> map) {
    return SettingsModel(
      ringtone: map['ringtone'] ?? '晨曦',
      localRingtone: map['localRingtone'],
      isVibrate: map['isVibrate'] == 1,
      ringDuration: map['ringDuration'] ?? 5,
      snoozeInterval: map['snoozeInterval'] ?? 5,
    );
  }
}