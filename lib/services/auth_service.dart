import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final auth = FirebaseAuth.instance;

  Future<User?> login(String email, String pass) async {
    final res = await auth.signInWithEmailAndPassword(
      email: email,
      password: pass,
    );
    return res.user;
  }

  Future<User?> signup(String email, String pass) async {
    final res = await auth.createUserWithEmailAndPassword(
      email: email,
      password: pass,
    );
    return res.user;
  }

  Future<void> logout() async {
    await auth.signOut();
  }
}
