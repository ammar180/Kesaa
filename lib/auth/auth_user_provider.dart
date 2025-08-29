import 'package:rxdart/rxdart.dart';
import '/models/index.dart';

import 'auth_manager.dart';

class KesaaAuthUser {
  KesaaAuthUser({
    required this.loggedIn,
    this.uid,
    this.userData,
  });

  bool loggedIn;
  String? uid;
  User? userData;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<KesaaAuthUser> kesaaAuthUserSubject =
    BehaviorSubject.seeded(KesaaAuthUser(loggedIn: false));
Stream<KesaaAuthUser> kesaaAuthUserStream() =>
    kesaaAuthUserSubject.asBroadcastStream().map((user) => currentUser = user);
