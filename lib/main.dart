import 'package:flutter/material.dart';

import 'data/menu_data.dart';
import 'screens/menu_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const KababjiMenuApp());
}

class KababjiMenuApp extends StatelessWidget {
  const KababjiMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'منيو ${RestaurantInfo.name}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const MenuScreen(),
    );
  }
}
