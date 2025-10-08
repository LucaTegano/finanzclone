import 'package:flutter/material.dart';
import 'package:finanz/widgets/skeleton.dart';

class CourseCardSkeleton extends StatelessWidget {
  final double? width;
  final double? height;

  const CourseCardSkeleton({
    super.key,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Skeleton(height: 120, width: double.infinity),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Skeleton(height: 26, width: 26, shape: BoxShape.circle),
                      const SizedBox(width: 8),
                      const Skeleton(height: 15, width: 50),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Skeleton(height: 18, width: 150),
                  const SizedBox(height: 4),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0),
                    child: Skeleton(height: 4, width: double.infinity),
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
