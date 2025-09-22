import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Sign In
  Future<AuthResponse> signInWithEmailPassword(
    String email,
    String password,
  ) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Sign Up with Name
  Future<AuthResponse> signUpWithEmailPassword(
    String name,
    String email,
    String password,
  ) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {
        'name': name, // Save name in user_metadata
      },
    );
  }

  // Sign Out
  Future<void> signOut() async {
    return await _supabase.auth.signOut();
  }

  // Get current user email
  String? getCurrentUserEmail() {
    final session = _supabase.auth.currentSession;
    final user = session?.user;
    return user?.email;
  }

  // Get current user name from metadata
  String? getCurrentUserName() {
    final session = _supabase.auth.currentSession;
    final user = session?.user;

    final metadata = user?.userMetadata;
    if (metadata != null && metadata.containsKey('name')) {
      return metadata['name'] as String?;
    }
    return null;
  }
}
