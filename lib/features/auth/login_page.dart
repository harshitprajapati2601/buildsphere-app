import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/session.dart';
import '../../core/config/app_config.dart';
import '../../core/widgets/ambient_background.dart';

/// Temporary role picker for testing navigation. Real login comes in Phase 6.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final session = SessionScope.of(context);
    return Scaffold(
      body: AmbientBackground(
       child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'BUILDSPHERE',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),
                for (final role in UserRole.values) ...[
                  FilledButton(
                    onPressed: () => session.signInAs(role),
                    child: Text('Continue as ${role.name}'),
                  ),
                  const SizedBox(height: 12),
                ],
                if (AppConfig.isDev)
                  TextButton(
                    onPressed: () => context.push('/style-guide'),
                    child: const Text('Open style guide'),
                  ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}
