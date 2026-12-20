import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

class RoundedScreenBody extends ConsumerWidget {
  const RoundedScreenBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: ColoredBox(
        color: AppColors.background,
        child: child,
      ),
    );
  }
}