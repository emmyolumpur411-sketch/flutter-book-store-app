import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/database_service.dart';
import '../../core/services/hive_service.dart';
import '../../shared/models/user.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final DatabaseService _databaseService = DatabaseService();

  User? _user;
  UserProfile? _userProfile;
  bool _isLoading = true;
  String? _errorMessage;

  // Getters
  User? get user => _user;
  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  bool get isSignedIn => _user != null;
  bool get isAdmin => _userProfile?.isAdmin ?? false;
  String? get errorMessage => _errorMessage;
  String? get userDisplayName => _userProfile?.displayName ?? _user?.displayName;
  String? get userEmail => _userProfile?.email ?? _user?.email;
  String? get userId => _user?.uid;

  // Constructor - listen to auth state changes
  AuthProvider() {
    _init();
  }

  void _init() {
    _authService.authStateChanges.listen((User? user) {
      _user = user;
      _isLoading = false;
      _errorMessage = null;

      if (user != null) {
        _onUserSignedIn();
      }

      notifyListeners();
    });
  }

  void _onUserSignedIn() async {
    // When user signs in, we can:
    // 1. Create/update user profile in Firestore
    // 2. Load user's cart from Firestore
    // 3. Sync any offline data

    if (_user != null) {
      debugPrint('User signed in: ${_user!.email}');

      // Load user profile from Firestore
      await _loadUserProfile();

      // Create user profile if it doesn't exist
      if (_userProfile == null) {
        await _createUserProfileIfNeeded();
      }

      // Load user cart from Firestore
      _loadUserCartFromFirestore();

      notifyListeners();
    }
  }

  Future<void> _loadUserProfile() async {
    try {
      if (_user != null) {
        _userProfile = await _databaseService.getUserProfile(_user!.uid);
        debugPrint('User profile loaded: ${_userProfile?.displayName ?? 'No profile'}');
      }
    } catch (e) {
      debugPrint('Error loading user profile: $e');
      _userProfile = null;
    }
  }

  Future<void> _createUserProfileIfNeeded() async {
    try {
      if (_user != null) {
        // Check if profile exists
        final existingProfile = await _databaseService.getUserProfile(_user!.uid);

        if (existingProfile == null) {
          // Create new user profile with default user role
          await _databaseService.createUserProfile(
            _user!.uid,
            _user!.email!,
            _user!.displayName,
            role: UserRole.user, // Default role
          );
          debugPrint('User profile created for: ${_user!.uid}');

          // Load the newly created profile
          await _loadUserProfile();
        } else {
          _userProfile = existingProfile;
        }
      }
    } catch (e) {
      debugPrint('Error creating user profile: $e');
    }
  }

  Future<void> _loadUserCartFromFirestore() async {
    try {
      // This will be implemented when we update the cart provider
      // to sync with Firestore
      debugPrint('User cart sync ready for: ${_user!.uid}');
    } catch (e) {
      debugPrint('Error loading user cart: $e');
    }
  }

  // Sign Up
  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _authService.signUp(email: email, password: password, name: name);

      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      debugPrint('Sign up error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Sign In
  Future<bool> signIn({required String email, required String password}) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _authService.signIn(email: email, password: password);

      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      debugPrint('Sign in error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Sign Out
  Future<void> signOut() async {
    try {
      await _authService.signOut();

      // Clear local data
      await HiveService.clearUserPreferences();
      // Cart will be cleared automatically when user logs out

      debugPrint('User signed out successfully');
    } catch (e) {
      debugPrint('Sign out error: $e');
      rethrow;
    }
  }

  // Reset Password
  Future<bool> resetPassword(String email) async {
    try {
      await _authService.resetPassword(email);
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      debugPrint('Password reset error: $e');
      return false;
    }
  }

  // Update Profile
  Future<bool> updateProfile({String? displayName, String? photoURL}) async {
    try {
      await _authService.updateProfile(
        displayName: displayName,
        photoURL: photoURL,
      );

      // Update Firestore profile
      if (_user != null && (displayName != null || photoURL != null)) {
        await _databaseService.updateUserProfile(_user!.uid, {
          if (displayName != null) 'displayName': displayName,
          if (photoURL != null) 'photoURL': photoURL,
        });

        // Reload user profile to get updated data
        await _loadUserProfile();
      }

      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      debugPrint('Profile update error: $e');
      return false;
    }
  }

  // Admin methods
  Future<bool> setUserRole(String userId, UserRole role) async {
    try {
      await _databaseService.setUserRole(userId, role);

      // If updating current user's role, reload profile
      if (_user != null && _user!.uid == userId) {
        await _loadUserProfile();
      }

      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update user role';
      debugPrint('Error updating user role: $e');
      return false;
    }
  }

  // Create admin user (for testing/development)
  Future<bool> createAdminUser(String email, String password, String name) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // First, sign up the user
      await _authService.signUp(email: email, password: password, name: name);

      // Then set their role to admin
      if (_user != null) {
        await _databaseService.createUserProfile(
          _user!.uid,
          email,
          name,
          role: UserRole.admin,
        );

        // Reload the profile to get admin status
        await _loadUserProfile();

        debugPrint('Admin user created successfully: $email');
        return true;
      }

      return false;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      debugPrint('Error creating admin user: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Convert Firebase errors to user-friendly messages
  String _getErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'No account found with this email address.';
        case 'wrong-password':
          return 'Incorrect password. Please try again.';
        case 'email-already-in-use':
          return 'An account already exists with this email address.';
        case 'weak-password':
          return 'Password is too weak. Please choose a stronger password.';
        case 'invalid-email':
          return 'Please enter a valid email address.';
        case 'user-disabled':
          return 'This account has been disabled.';
        case 'too-many-requests':
          return 'Too many attempts. Please try again later.';
        case 'network-request-failed':
          return 'Network error. Please check your connection.';
        default:
          return 'An error occurred. Please try again.';
      }
    }

    return error.toString();
  }
}
