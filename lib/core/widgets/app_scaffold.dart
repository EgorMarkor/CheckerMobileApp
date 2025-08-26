// TODO: общий каркас + нижняя навигация
import 'package:flutter/material.dart';

class AppScaffold extends StatelessWidget {
  final Widget child;
  const AppScaffold({super.key, required this.child});
  @override
  Widget build(BuildContext context) => Scaffold(body: child);
}
