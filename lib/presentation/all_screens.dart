/*
 * @ Author: Antigravity
 * @ Created: 2026-11-26
 * @ Purpose: Debug screen listing all routes in the app.
 */

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cinema_booking/presentation/router.dart';

class AllScreensPage extends StatelessWidget {
  const AllScreensPage({super.key});

  // Extract routes from the global router for debugging
  List<GoRoute> get _routes => appRouter.routes.whereType<GoRoute>().toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Screens (Debug)')),
      body: ListView.builder(
        itemCount: _routes.length,
        itemBuilder: (context, index) {
          final route = _routes[index];
          return ListTile(
            title: Text(route.path),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => context.go(route.path),
          );
        },
      ),
    );
  }
}
