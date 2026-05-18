import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class EmptyShelfWidget extends StatelessWidget {
  const EmptyShelfWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.amber.withOpacity(0.2),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.auto_stories_rounded,
                size: 44,
                color: AppColors.amber,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Your shelf is empty',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Search for books and add them\nto start building your collection',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 15,
                color: AppColors.textSecondary,
                fontStyle: FontStyle.italic,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.amber.withOpacity(0.2)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_downward_rounded,
                      size: 16, color: AppColors.amber),
                  SizedBox(width: 8),
                  Text(
                    'Tap Discover to find books',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.amberLight,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
