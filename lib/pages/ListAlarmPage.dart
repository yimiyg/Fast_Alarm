import 'package:fast_alarm/components/AddAlarmDiaglog.dart';
import 'package:fast_alarm/components/AlarmTile.dart';
import 'package:fast_alarm/components/SettingsDialog.dart';
import 'package:fast_alarm/models/AlarmModel.dart';
import 'package:fast_alarm/pages/DeleteAlarmPage.dart';
import 'package:flutter/material.dart';

// Flutter 本身并不自带深蓝色，自定义
const MaterialColor deepBlue = MaterialColor(
  0xFF1976D2, // 深蓝色的值
  <int, Color>{
    50: Color(0xFFE3F2FD),
    100: Color(0xFFBBDEFB),
    200: Color(0xFF90CAF9),
    300: Color(0xFF64B5F6),
    400: Color(0xFF42A5F5),
    500: Color(0xFF2196F3),
    600: Color(0xFF1E88E5),
    700: Color(0xFF1976D2),  // 当前选择 Colors.blue[700]
    800: Color(0xFF1565C0),
    900: Color(0xFF0D47A1),
  }
);

const MaterialColor defineGrey = MaterialColor(
  0xFFFAFAFA,
  <int, Color>{
    50: Color(0xFFFAFAFA),
    100: Color(0xFFF5F5F5),
    200: Color(0xFFEEEEEE),
    300: Color(0xFFE0E0E0),
    350: Color.fromARGB(255, 237, 214, 214), 
    400: Color(0xFFBDBDBD),
    500: Color(0xFF9E9E9E),
    600: Color(0xFF757575),
    700: Color(0xFF616161),
    800: Color(0xFF424242),
    850: Color(0xFF303030), 
    900: Color(0xFF212121),
  }
);

class ListAlarmPage extends StatefulWidget {
  const ListAlarmPage({Key? key}) : super(key: key);

  @override
  State<ListAlarmPage> createState() => _ListAlarmPageState();
}

class _ListAlarmPageState extends State<ListAlarmPage> {
  // 手动控制深浅模式
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '闹钟',
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? _darkTheme : _lightTheme,
      home: AlarmListScreen(onToggleTheme: _toggleTheme),
    );
  }

  // 浅色主题 - 你可以随意修改这些颜色
  ThemeData get _lightTheme {
    return ThemeData(
      // 设置主题为浅色模式
      brightness: Brightness.light,
      // 主题主色调 - 影响按钮、开关、选中状态等
      primarySwatch: deepBlue,
      // 启用 Material 3 设计风格（更新、更圆润的样式）
      useMaterial3: true,
      // 页面主体背景色（Scaffold 的背景）
      scaffoldBackgroundColor: Colors.grey[50],

      appBarTheme: const AppBarTheme(
        backgroundColor: defineGrey,      // 应用栏背景色
        foregroundColor: Colors.black,     // 应用栏上图标和文字的颜色
        elevation: 0,                        // 应用栏阴影高度（0 表示无阴影）
      ),
      
      cardTheme: const CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        color: Colors.white,
      ),
    );
  }

  // 深色主题 - 你可以随意修改这些颜色
  ThemeData get _darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primarySwatch: deepBlue,
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.grey[900],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        color: Colors.grey[850],
      ),
    );
  }
}

class AlarmListScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  
  const AlarmListScreen({Key? key, required this.onToggleTheme}) : super(key: key);

  @override
  State<AlarmListScreen> createState() => _AlarmListScreenState();
}

class _AlarmListScreenState extends State<AlarmListScreen> {
  late List<Alarm> _alarms;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _initAlarms();
    _startTimer();
  }

  void _initAlarms() {
    // TODO 测试数据，后续从数据库读取
    List<Alarm> alarms = [
      Alarm(id: 1, hour: 1, minute: 30, isEnabled: true),
      Alarm(id: 2, hour: 7, minute: 30, isEnabled: true),
      Alarm(id: 3, hour: 12, minute: 30, isEnabled: true),
      Alarm(id: 4, hour: 18, minute: 0, isEnabled: false),
      Alarm(id: 5, hour: 22, minute: 0, isEnabled: true),
    ];
    
    alarms.sort((a, b) {
      return (a.hour * 60 + a.minute).compareTo(b.hour * 60 + b.minute);
    });
    
    _alarms = alarms;
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _now = DateTime.now();
        });
        _startTimer();
      }
    });
  }

  String _getNextAlarmText() {
    final enabledAlarms = _alarms.where((alarm) => alarm.isEnabled).toList();
    if (enabledAlarms.isEmpty) return '闹钟';
    
    final now = _now;
    
    Duration? shortestDuration;
    
    for (var alarm in enabledAlarms) {
      DateTime todayTrigger = DateTime(
        now.year,
        now.month,
        now.day,
        alarm.hour,
        alarm.minute,
      );
      
      DateTime nextTrigger = todayTrigger.isBefore(now) 
          ? todayTrigger.add(const Duration(days: 1))
          : todayTrigger;
      
      Duration duration = nextTrigger.difference(now);
      
      if (shortestDuration == null || duration < shortestDuration) {
        shortestDuration = duration;
      }
    }
    
    if (shortestDuration == null) return '闹钟';
    
    if (shortestDuration.inHours > 0) {
      return '${shortestDuration.inHours} 小时 ${shortestDuration.inMinutes % 60} 分后响铃';
    } else if (shortestDuration.inMinutes > 0) {
      return '${shortestDuration.inMinutes} 分后响铃';
    } else {
      return '1 分钟内响铃';
    }
  }

  void _showAddAlarmDialog(int count) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => AddAlarmDialog(count: count),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final nextAlarmText = _getNextAlarmText();
    
    return Scaffold(
      appBar: AppBar(
      title: Padding(
        padding: const EdgeInsets.only(top: 10), // 向下移动一点
        child: Text(nextAlarmText),
      ),
      centerTitle: true, // 确保标题始终居中
      actions: [
        // 主题切换按钮已注释
        // IconButton(
        //   icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
        //   onPressed: widget.onToggleTheme,
        //   tooltip: '切换深浅模式',
        // ),
        // 设置按钮
        Padding(
          padding: const EdgeInsets.only(top: 10, right: 12), // 往左移动相当于右边距加大
          child: IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) => const SettingsDialog(),
              );
            },
            tooltip: '',
          ),
        ),
      ],
    ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _alarms.length,
        itemBuilder: (context, index) {
          final alarm = _alarms[index];
          return _buildAlarmTile(alarm, isDarkMode);
        },
      ),
      bottomNavigationBar: Container(
        height: 75,
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[900] : Colors.white,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
              width: 1,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            // 左侧5个按钮
            Expanded(
              child: GestureDetector(
                onTap: () => _showAddAlarmDialog(5),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Icon(
                          Icons.add_circle_outline,
                          size: 32,
                          color: isDarkMode ? Colors.grey[400] : Colors.black,
                        ),
                        Positioned(
                          top: -2,
                          right: -4,
                          child: Container(
                            width: 18,
                            height: 18,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isDarkMode ? Colors.grey[400] : Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              '5',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // 中间10个按钮
            Expanded(
              child: GestureDetector(
                onTap: () => _showAddAlarmDialog(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Icon(
                          Icons.add_circle_outline,
                          size: 32,
                          color: isDarkMode ? Colors.grey[400] : Colors.black,
                        ),
                        Positioned(
                          top: -2,
                          right: -4,
                          child: Container(
                            width: 22, // 10需要稍宽一点
                            height: 18,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isDarkMode ? Colors.grey[400] : Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              '10',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // 右侧15个按钮
            Expanded(
              child: GestureDetector(
                onTap: () => _showAddAlarmDialog(15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Icon(
                          Icons.add_circle_outline,
                          size: 32,
                          color: isDarkMode ? Colors.grey[400] : Colors.black,
                        ),
                        Positioned(
                          top: -2,
                          right: -4,
                          child: Container(
                            width: 22, // 15也需要稍宽一点
                            height: 18,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isDarkMode ? Colors.grey[400] : Colors.black,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              '15',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlarmTile(Alarm alarm, bool isDarkMode) {
    return AlarmTile(
      alarm: alarm,
      isDarkMode: isDarkMode,
      isSelectionMode: false,
      onTap: () {}, // 点击事件（暂时为空）
      onLongPress: () async { // 传递回调函数
        final deletedIds = await Navigator.push<List<int>>( // pop 操作将返回 Future<List<int>>，需要异步来等待返回
          context,
          MaterialPageRoute(
            builder: (context) => DeleteAlarmPage(
              alarms: _alarms,
              initialSelectedId: alarm.id,
            ),
          ),
        );
        
        if (deletedIds != null && deletedIds.isNotEmpty) {
          setState(() {
            _alarms.removeWhere((alarm) => deletedIds.contains(alarm.id));  // ***
          });
        }
      },
      onSwitchChanged: (value) {
        setState(() {
          alarm.isEnabled = value;
        });
      },
    );
  }
}