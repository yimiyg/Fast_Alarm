import 'package:flutter/material.dart';
import 'package:fast_alarm/models/AlarmModel.dart';

class AlarmTile extends StatelessWidget {
  final Alarm alarm;
  final bool isDarkMode;  // 根据系统深浅模式来切换显示颜色
  final bool isSelectionMode; // 是否为选择模式（删除页面）
  final bool isSelected; // 是否被选中（仅在选择模式下有效）
  // 下述接收回调函数
  final VoidCallback? onTap;  // 限制传 void Function() 类型的函数（无参数，无返回值）
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onSwitchChanged; // 开关变化回调（仅列表页面）  // 限制传 void Function(bool) 类型的函数（接收一个 bool 参数，无返回值）
  final ValueChanged<bool>? onSelectionChanged; // 选择变化回调（仅删除页面）

  const AlarmTile({
    Key? key,
    required this.alarm,
    required this.isDarkMode,
    this.isSelectionMode = false,
    this.isSelected = false,
    this.onTap,
    this.onLongPress,
    this.onSwitchChanged,
    this.onSelectionChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double opacity = alarm.isEnabled ? 1.0 : 0.4;
    
    final timeColor = alarm.isEnabled 
        ? (isDarkMode ? Colors.white : Colors.black87)
        : (isDarkMode ? Colors.grey[600] : Colors.grey[400]);
    
    final amPmColor = alarm.isEnabled 
        ? (isDarkMode ? Colors.grey[400] : Colors.grey[600])
        : (isDarkMode ? Colors.grey[700] : Colors.grey[400]);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      elevation: isDarkMode ? 2 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: isDarkMode ? Colors.grey[850] : Colors.white,  // 只根据深色模式决定背景色，移除选择模式相关逻辑
      child: InkWell(
        onTap: () {
          if (isSelectionMode) {
            // 选择模式下，点击触发选择回调
            onSelectionChanged?.call(!isSelected);  // ***
          } else {
            // 列表模式下，点击触发普通点击回调
            onTap?.call();
          }
        },
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Opacity( // 透明度组件
            opacity: isSelectionMode ? 1.0 : opacity, // 选择模式下不透明度固定为 1 
            child: Row(
              children: [
                // 时间显示
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      alarm.formattedTime,
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w400,
                        color: timeColor,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        alarm.amPm,
                        style: TextStyle(
                          fontSize: 14,
                          color: amPmColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                // 右侧控件
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (isSelectionMode)
                        // 选择模式：勾选框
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
                        )
                      else
                        // 列表模式：开关
                        Switch(
                          value: alarm.isEnabled,
                          onChanged: onSwitchChanged,
                          activeColor: Colors.blue,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}