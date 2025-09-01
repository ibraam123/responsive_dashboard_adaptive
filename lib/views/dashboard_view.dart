import 'package:flutter/material.dart';
import 'package:responsive_dashboard_adaptive/views/adaptive_layout.dart';

import '../widgets/dashboard_desktop_layout.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AdaptiveLayout(
        mobileLayout: (context) => const Center(child: Text('Mobile layout')),
        tabletLayout: (context) => const Center(child: Text('Tablet layout')),
        desktopLayout: (context) => const DashboardDesktopLayout(),
      ),
    );
  }
}
