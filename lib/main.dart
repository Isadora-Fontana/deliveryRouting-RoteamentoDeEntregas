import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const EntregasApp());
}

/// Remove completamente o efeito de overscroll (stretch/glow) em todas as telas.
class _SemOverscroll extends ScrollBehavior {
  const _SemOverscroll();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child; // sem indicador nenhum
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const ClampingScrollPhysics(); // sem bounce/stretch
  }
}

class EntregasApp extends StatelessWidget {
  const EntregasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roteamento de Entregas',
      debugShowCheckedModeBanner: false,
      scrollBehavior: const _SemOverscroll(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
