import 'package:fast_alarm/pages/LocalMusicPickerPage.dart';
import 'package:flutter/material.dart';

class RingtonePickerPage extends StatefulWidget {
  const RingtonePickerPage({Key? key}) : super(key: key);

  @override
  State<RingtonePickerPage> createState() => _RingtonePickerPageState();
}

class _RingtonePickerPageState extends State<RingtonePickerPage> {
  // 当前选中的铃声
  String _selectedRingtone = '晨曦';
  // 振动开关状态
  bool _isVibrate = true;
  // 从数据库读取的音乐（如果有的话）
  // TODO
  String? _localMusic = '本地音乐测试数据';  // 如果为null，就不显示本地音乐列表项

  final List<String> _systemRingtones = [
    '晨曦',
    '微风',
    '海浪',
    '鸟鸣',
    '钢琴曲',
    '电子音',
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        // 使用Leading替换默认返回按钮，并去掉Tooltip
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: '',  // 设置为空字符串去掉悬浮提示
        ),
        title: const Text('闹钟铃声'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          // 振动设置项
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            elevation: isDarkMode ? 2 : 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  const Text(
                    '振动',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const Spacer(),
                  Transform.scale(
                    scale: 0.9,
                    child: Switch(
                      value: _isVibrate,
                      onChanged: (value) {
                        setState(() {
                          _isVibrate = value;
                        });
                      },
                      activeColor: isDarkMode ? Colors.blue[400] : Colors.blue,
                      activeTrackColor: isDarkMode 
                          ? Colors.blue[900]?.withValues(alpha: 0.5)
                          : Colors.blue.withValues(alpha: 0.5),
                      inactiveThumbColor: isDarkMode ? Colors.grey[400] : Colors.grey[50],
                      inactiveTrackColor: isDarkMode 
                          ? Colors.grey[700]
                          : Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          
          // 选择本地音乐（带箭头）
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            elevation: isDarkMode ? 2 : 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LocalMusicPickerPage(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Row(
                  children: [
                    const Text(
                      '选择本地音乐',
                      style: TextStyle(fontSize: 16),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right,
                      color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // 从数据库读取的音乐列表项（如果有文字才显示）
          if (_localMusic != null) ...[
            const SizedBox(height: 8),
            
            // 本地音乐列表项
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              elevation: isDarkMode ? 2 : 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: isDarkMode ? Colors.grey[850] : Colors.white,
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedRingtone = _localMusic!;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _localMusic!,
                          style: TextStyle(
                            fontSize: 16,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedRingtone == _localMusic
                                ? (isDarkMode ? Colors.blue[400]! : Colors.blue)
                                : (isDarkMode ? Colors.grey[600]! : Colors.grey[400]!),
                            width: 2,
                          ),
                          color: Colors.transparent,
                        ),
                        child: _selectedRingtone == _localMusic
                            ? Center(
                                child: Container(
                                  width: 14,
                                  height: 14,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDarkMode ? Colors.blue[400] : Colors.blue,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 16),
          
          // 系统铃声标题
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              '系统铃声',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ),
          
          // 系统铃声大卡片
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            elevation: isDarkMode ? 2 : 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            child: Column(
              children: List.generate(_systemRingtones.length, (index) {
                final ringtone = _systemRingtones[index];
                final isSelected = _selectedRingtone == ringtone;
                final isLast = index == _systemRingtones.length - 1;
                
                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          _selectedRingtone = ringtone;
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                ringtone,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isDarkMode ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? (isDarkMode ? Colors.blue[400]! : Colors.blue)
                                      : (isDarkMode ? Colors.grey[600]! : Colors.grey[400]!),
                                  width: 2,
                                ),
                                color: Colors.transparent,
                              ),
                              child: isSelected
                                  ? Center(
                                      child: Container(
                                        width: 14,
                                        height: 14,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: isDarkMode ? Colors.blue[400] : Colors.blue,
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (!isLast)
                      Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: isDarkMode ? Colors.grey[800] : Colors.grey[300],
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}