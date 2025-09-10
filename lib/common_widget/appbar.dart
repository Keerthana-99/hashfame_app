import 'package:flutter/material.dart';
import 'package:hashfame_app/common_widget/app_colors.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({super.key, this.title});

  final String? title;

  @override
Widget build(BuildContext context) {
  return AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    title: title != null
        ? Text(
            title!,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          )
        : null,
    actions: [
      Container(
        margin: const EdgeInsets.only(right: 16.0),
        child: CircleAvatar(
          radius: 20,
          backgroundColor: Colors.transparent,
          child: Icon(Icons.menu, color: Colors.white),
        ),
      ),
    ],
    flexibleSpace: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            appbarColor,
            appbarGradientEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    ),
  );
}
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}