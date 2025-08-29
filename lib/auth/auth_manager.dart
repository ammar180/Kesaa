import 'dart:convert';
import 'package:flutter/foundation.dart';
import '/models/index.dart';
import 'package:pocketbase/pocketbase.dart';

import 'auth_user_provider.dart';

export 'auth_manager.dart';

class AuthManager {
  final PocketBase pb;

  AuthManager(this.pb) {
    pb.authStore.onChange.listen((_) {
      final updatedUser = KesaaAuthUser(
        loggedIn: pb.authStore.isValid,
        uid: pb.authStore.record?.id,
        userData: pb.authStore.record != null
            ? User.fromRecord(pb.authStore.record!)
            : null,
      );
      kesaaAuthUserSubject.add(updatedUser);
      currentUser = updatedUser;
    });
  }

  Future signOut() async {
    pb.authStore.clear();
    final loggedOut = KesaaAuthUser(loggedIn: false);
    kesaaAuthUserSubject.add(loggedOut);
    currentUser = loggedOut;
  }

  Future<KesaaAuthUser?> signIn({
    String? authenticationToken,
    String? refreshToken,
    DateTime? tokenExpiration,
    String? authUid,
    User? userData,
  }) async {
    return _updateCurrentUser(
      authenticationToken: authenticationToken,
      refreshToken: refreshToken,
      tokenExpiration: tokenExpiration,
      authUid: authUid,
      userData: userData,
    );
  }

  void updateAuthUserData({
    String? authenticationToken,
    String? refreshToken,
    DateTime? tokenExpiration,
    String? authUid,
    User? userData,
  }) {
    assert(currentUser?.loggedIn ?? false,
        'User must be logged in to update auth user data.');
    _updateCurrentUser(
      authenticationToken: authenticationToken,
      refreshToken: refreshToken,
      tokenExpiration: tokenExpiration,
      authUid: authUid,
      userData: userData,
    );
  }

  KesaaAuthUser? _updateCurrentUser({
    String? authenticationToken,
    String? refreshToken,
    DateTime? tokenExpiration,
    String? authUid,
    User? userData,
  }) {
    if (authenticationToken != null) {
      pb.authStore.save(
        authenticationToken,
        userData != null ? RecordModel.fromJson(userData.toJson()) : null,
      );
    }

    final updatedUser = KesaaAuthUser(
      loggedIn: authenticationToken != null,
      uid: authUid ?? pb.authStore.record?.id,
      userData: userData,
    );

    kesaaAuthUserSubject.add(updatedUser);
    currentUser = updatedUser;
    return updatedUser;
  }

  Future initialize() async {
    try {
      await ensureValidToken(); // ensure token is verified/refreshed

      final updatedUser = KesaaAuthUser(
        loggedIn: pb.authStore.isValid,
        uid: pb.authStore.record?.id,
        userData: pb.authStore.record != null
            ? User.fromRecord(pb.authStore.record!)
            : null,
      );
      kesaaAuthUserSubject.add(updatedUser);
      currentUser = updatedUser;
    } catch (e) {
      if (kDebugMode) print('Error initializing auth: $e');
    }
  }

  void persistAuthData() {
    // no-op: pb.authStore handles persistence
  }

  /// Ensures the current token is valid, refreshes it if needed.
  Future<bool> ensureValidToken() async {
    final token = pb.authStore.token;
    if (token.isEmpty) return false;
    try {
      await pb.collection('users').authRefresh();
      return true;
    } catch (_) {
      pb.authStore.clear();
      return false;
    }
  }

  // === Getters, consistent with your original API ===

  String? get authenticationToken => pb.authStore.token;
  String? get refreshToken => null; // Not supported in PocketBase

  DateTime? get tokenExpiration {
    final token = pb.authStore.token;
    if (token.isEmpty) return null;
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final payload = utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      );
      final data = jsonDecode(payload);
      if (data is Map && data['exp'] != null) {
        return DateTime.fromMillisecondsSinceEpoch(data['exp'] * 1000);
      }
    } catch (_) {}
    return null;
  }

  String? get uid => pb.authStore.record?.id;
  User? get userData => currentUser?.userData;
}

KesaaAuthUser? currentUser;
bool get loggedIn => currentUser?.loggedIn ?? false;
