import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/auth/session.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

class BuildSphereApp extends StatefulWidget {
  const BuildSphereApp({super.key});

  @override
  State<BuildSphereApp> createState() => _BuildSphereAppState();
}

class _BuildSphereAppState extends State<BuildSphereApp> {
  final Session _session = Session();
  late final GoRouter _router = createRouter(_session);

  @override
  void initState() {
    super.initState();
    _session.restore();
  }

  @override
  void dispose() {
    _router.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SessionScope(
      session: _session,
      child: MaterialApp.router(
        title: 'BuildSphere CRM',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        routerConfig: _router,
      ),
    );
  }
}
