import 'package:flutter/material.dart';
import 'package:protein_structure/common/layout/breakpoints.dart';
import 'package:protein_structure/features/protein/presentation/view/protein_list_screen.dart';

class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.child});

  final Widget child;

  static const double _listWidth = 420;

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return child;
    return Row(
      children: [
        const SizedBox(width: _listWidth, child: ProteinListScreen()),
        const VerticalDivider(width: 1),
        Expanded(
          child: ScaffoldMessenger(child: child),
        ),
      ],
    );
  }
}
