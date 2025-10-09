import 'package:flutter/material.dart';

class HomeDesktopSkeleton extends StatelessWidget {
  const HomeDesktopSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 90,
      height: 32,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Color(0xFFE0E0E0),
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}
