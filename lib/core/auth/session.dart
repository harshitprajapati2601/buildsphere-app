import 'package:flutter/widgets.dart';

enum UserRole { superAdmin, siteAdmin, siteEngineer }

enum SessionStatus { loading, signedOut, signedIn }

/// Temporary stand-in. Phase 6 replaces this with Firebase login and
/// the role returned by GET /api/v1/me.
class Session extends ChangeNotifier {
  SessionStatus status = SessionStatus.loading;
  UserRole? role;

  Future<void> restore() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    status = SessionStatus.signedOut;
    notifyListeners();
  }

  void signInAs(UserRole newRole) {
    role = newRole;
    status = SessionStatus.signedIn;
    notifyListeners();
  }

  void signOut() {
    role = null;
    status = SessionStatus.signedOut;
    notifyListeners();
  }
}

class SessionScope extends InheritedWidget {
  const SessionScope({super.key, required this.session, required super.child});

  final Session session;

  static Session of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SessionScope>()!.session;

  @override
  bool updateShouldNotify(SessionScope oldWidget) =>
      session != oldWidget.session;
}
