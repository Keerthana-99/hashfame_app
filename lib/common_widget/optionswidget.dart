import 'package:flutter/material.dart';
import 'package:hashfame_app/common_widget/app_colors.dart';

class OptionsWidget extends StatefulWidget {
  const OptionsWidget({super.key});
  @override
  State<OptionsWidget> createState() => _OptionsWidgetState();
}

class _OptionsWidgetState extends State<OptionsWidget> {
  int _selectedIndex = 1;
  final List<String> tabs = [
    "For You",
    "Recent",
    "My Requests",
    "Top Rated",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        itemCount: tabs.length,
        separatorBuilder: (_, __) => SizedBox(width: 8),
        itemBuilder: (context, index) {
          final bool isSelected = _selectedIndex == index;
          return ChoiceChip(
            key: ValueKey(tabs[index]),
            label: Text(
              tabs[index],
              style: TextStyle(
                color:  Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            selected: false,
            backgroundColor: isSelected? bottomiconColor.withValues(alpha: 0.1):Colors.white,
            selectedColor: Colors.white,
            shape: StadiumBorder(
              side: BorderSide(
                color: isSelected ? appbarColor : Colors.black12,
                width: isSelected ? 2.0 : 1.0,
              ),
            ),
            elevation: 0,
            onSelected: (_) => setState(() => _selectedIndex = index),
          );
        },
      ),
    );
  }
}
