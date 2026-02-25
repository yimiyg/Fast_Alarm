import 'package:flutter/material.dart';

class LocalMusicPickerPage extends StatefulWidget {
  const LocalMusicPickerPage({Key? key}) : super(key: key);

  @override
  State<LocalMusicPickerPage> createState() => _LocalMusicPickerPageState();
}

class _LocalMusicPickerPageState extends State<LocalMusicPickerPage> {
  String? _selectedMusic;  // 默认null，表示没有选中任何音乐

  final List<String> _localMusics = [
    '本地音乐1.mp3',
    '本地音乐2.mp3', 
    '本地音乐3.mp3',
    '本地音乐4.mp3',
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        // 使用Leading替换默认返回按钮，并去掉Tooltip
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // 返回时如果有选中的音乐，保存到数据库
            if (_selectedMusic != null) {
              // TODO: 将选中的音乐写入数据库
              // 例如：Database.insert('local_music', _selectedMusic);
              print('准备写入数据库: $_selectedMusic');
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('已添加: $_selectedMusic'),
                  duration: const Duration(seconds: 1),
                ),
              );
            }
            Navigator.pop(context);
          },
          tooltip: '',  // 设置为空字符串去掉悬浮提示
        ),
        title: const Text('选择本地音乐'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            elevation: isDarkMode ? 2 : 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            child: Column(
              children: List.generate(_localMusics.length, (index) {
                final music = _localMusics[index];
                final isSelected = _selectedMusic == music;
                final isLast = index == _localMusics.length - 1;
                
                return Column(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          // 点击时选中，再次点击同一个取消选中
                          if (_selectedMusic == music) {
                            _selectedMusic = null;
                          } else {
                            _selectedMusic = music;
                          }
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                music,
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