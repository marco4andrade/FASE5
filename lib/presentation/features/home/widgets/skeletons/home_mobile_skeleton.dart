import 'package:flutter/material.dart';

class HomeMobileSkeleton extends StatelessWidget {
  const HomeMobileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 70,
      height: 28,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Color(0xFFE0E0E0),
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}
