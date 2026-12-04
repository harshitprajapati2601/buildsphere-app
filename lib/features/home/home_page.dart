import 'package:flutter/material.dart';

import '../../core/auth/session.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: SessionScope.of(context).signOut,
          ),
        ],
      ),
      body: Center(child: Text('$title home')),
    );
  }
}
