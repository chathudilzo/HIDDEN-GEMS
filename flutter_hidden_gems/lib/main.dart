import 'package:flutter/material.dart';
import 'package:flutter_hidden_gems/01_skeleton_dashboard/ui/dashboard_screen.dart';
import 'package:flutter_hidden_gems/02_3d_configurator/ui/configurator_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: HiddenGemsApp()));
}

class HiddenGemsApp extends StatelessWidget {
  const HiddenGemsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter skeletonizer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const ConfiguratorScreen(),
    );
  }
}
