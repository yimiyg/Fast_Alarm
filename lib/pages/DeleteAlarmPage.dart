import 'package:flutter/material.dart';
import 'package:fast_alarm/models/AlarmModel.dart';
import 'package:fast_alarm/components/AlarmTile.dart';
import 'package:flutter/foundation.dart' show debugPrint;

class DeleteAlarmPage extends StatefulWidget {
  final List<Alarm> alarms;
  final int? initialSelectedId;

  const DeleteAlarmPage({
    Key? key, 
    required this.alarms,
    this.initialSelectedId,
  }) : super(key: key);

  @override
  State<DeleteAlarmPage> createState() => _DeleteAlarmPageState();
}

class _DeleteAlarmPageState extends State<DeleteAlarmPage> {
  late final Set<int> _selectedIds;

  bool get isAllSelected => _selectedIds.length == widget.alarms.length;

  @override
  void initState() {
    super.initState();
    _selectedIds = {};
    if (widget.initialSelectedId != null) {
      _selectedIds.add(widget.initialSelectedId!);
    }
  }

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
        title: Text(
          _selectedIds.isEmpty ? '未选择' : '已选择 ${_selectedIds.length} 项',
          style: const TextStyle(fontSize: 18),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: widget.alarms.length,
              itemBuilder: (context, index) {
                final alarm = widget.alarms[index];
                final isSelected = _selectedIds.contains(alarm.id);
                
                return AlarmTile(
                  alarm: alarm,
                  isDarkMode: isDarkMode,
                  isSelectionMode: true,
                  isSelected: isSelected,
                  onSelectionChanged: (selected) {  // 接收来自 AlarmTile 的 !isSelected
                    setState(() {
                      if (selected) {
                        _selectedIds.add(alarm.id);
                      } else {
                        _selectedIds.remove(alarm.id);
                      }
                    });
                  },
                );
              },
            ),
          ),
          
          Container(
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
            child: Row( // 底部条形栏
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _selectedIds.isEmpty ? null : () {
                      debugPrint('准备删除闹钟IDs: $_selectedIds');
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('已删除 ${_selectedIds.length} 个闹钟'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                      
                      Navigator.pop(context, _selectedIds.toList());  // ***
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 28,
                          color: _selectedIds.isEmpty
                              ? (isDarkMode ? Colors.grey[700] : Colors.grey[400])
                              : (isDarkMode ? Colors.grey[400] : Colors.black),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '删除',
                          style: TextStyle(
                            fontSize: 12,
                            color: _selectedIds.isEmpty
                                ? (isDarkMode ? Colors.grey[700] : Colors.grey[400])
                                : (isDarkMode ? Colors.grey[400] : Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isAllSelected) {
                          _selectedIds.clear();
                        } else {
                          _selectedIds.clear();
                          for (var alarm in widget.alarms) {
                            _selectedIds.add(alarm.id);
                          }
                        }
                      });
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.select_all,
                          size: 28,
                          color: isAllSelected
                              ? (isDarkMode ? Colors.blue[400] : Colors.blue)
                              : (isDarkMode ? Colors.grey[400] : Colors.black),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isAllSelected ? '取消全选' : '全选',
                          style: TextStyle(
                            fontSize: 12,
                            color: isAllSelected
                                ? (isDarkMode ? Colors.blue[400] : Colors.blue)
                                : (isDarkMode ? Colors.grey[400] : Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}