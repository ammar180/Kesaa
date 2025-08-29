import '/utils/pocketbase.dart';
import '/models/index.dart';

import 'auth_manager.dart';
export 'auth_manager.dart';

final _authManager = AuthManager(pb);
AuthManager get authManager => _authManager;

String get currentUserUid => currentUser?.uid ?? '';
String? get currentAuthenticationToken => authManager.authenticationToken;
String? get currentAuthRefreshToken => authManager.refreshToken;
DateTime? get currentAuthTokenExpiration => authManager.tokenExpiration;
User? get currentUserData => currentUser?.userData;
