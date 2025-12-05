/*

  Constrained Scaffold

  this is a normal scaffold but the width is constrained 
  so that it behaves consistently on larger screens (particular for web browsers)

 */

import 'package:flutter/material.dart';

class ConstrainedScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appbar;
  final Widget? drawer;

  const ConstrainedScaffold({
    super.key,
    this.appbar,
    required this.body,
    this.drawer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbar,
      drawer: drawer,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 430, // apply your global constraint here
          ),
          child: body,
        ),
      ),
    );
  }
}
