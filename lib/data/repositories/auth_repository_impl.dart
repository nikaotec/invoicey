import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  AuthUser? _mapFirebaseUser(User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }

  @override
  Stream<AuthUser?> get authStateChanges =>
      _firebaseAuth.authStateChanges().map(_mapFirebaseUser);

  @override
  Future<AuthUser?> signInWithEmail(String email, String password) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _mapFirebaseUser(credential.user);
  }

  @override
  Future<AuthUser?> signUpWithEmail(String email, String password) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _mapFirebaseUser(credential.user);
  }

  @override
  Future<AuthUser?> signInWithGoogle() async {
    // Placeholder for actual Google Sign In logic
    // Implementation would require google_sign_in package setup
    throw UnimplementedError('Google Sign In requires native configuration');
  }

  @override
  Future<AuthUser?> signInWithApple() async {
    // Placeholder for actual Apple Sign In logic
    throw UnimplementedError('Apple Sign In requires native configuration');
  }

  @override
  Future<void> signOut() => _firebaseAuth.signOut();

  @override
  AuthUser? get currentUser => _mapFirebaseUser(_firebaseAuth.currentUser);
}
