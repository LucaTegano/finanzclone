import 'package:flutter/material.dart';
import 'package:finanz/widgets/skeleton.dart';

class HomeHeaderSkeleton extends StatelessWidget {
  const HomeHeaderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Skeleton(height: 24, width: 200),
    );
  }
}
