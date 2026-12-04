import 'package:go_router/go_router.dart';

import '../../features/auth/login_page.dart';
import '../../features/home/home_page.dart';
import '../../features/splash/splash_page.dart';
import '../../features/style_guide/style_guide_page.dart';
import '../config/app_config.dart';
import '../auth/session.dart';

String homeFor(UserRole role) => switch (role) {
      UserRole.superAdmin => '/super-admin',
      UserRole.siteAdmin => '/site-admin',
      UserRole.siteEngineer => '/engineer',
    };

GoRouter createRouter(Session session) {
  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: session,
    redirect: (context, state) {
      final here = state.matchedLocation;
      // The style guide is open in dev builds only.
      if (AppConfig.isDev && here == '/style-guide') return null;
      final String target;
      switch (session.status) {
        case SessionStatus.loading:
          target = '/splash';
        case SessionStatus.signedOut:
          target = '/login';
        case SessionStatus.signedIn:
          // Each role may only open its own area.
          target = homeFor(session.role!);
      }
      return here == target ? null : target;
    },
    routes: [
      GoRoute(path: '/style-guide', builder: (_, __) => const StyleGuidePage()),
      GoRoute(path: '/splash', builder: (_, __) => const SplashPage()),
      GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
      GoRoute(
        path: '/super-admin',
        builder: (_, __) => const HomePage(title: 'Super Admin'),
      ),
      GoRoute(
        path: '/site-admin',
        builder: (_, __) => const HomePage(title: 'Site Admin'),
      ),
      GoRoute(
        path: '/engineer',
        builder: (_, __) => const HomePage(title: 'Site Engineer'),
      ),
    ],
  );
}
