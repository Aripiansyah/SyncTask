class AuthState {
  final bool isLoading;
  final String? userId;
  final String? role;
  final String? fullName;

  AuthState._({required this.isLoading, this.userId, this.role, this.fullName});

  factory AuthState.loading() => AuthState._(isLoading: true);

  factory AuthState.unauthenticated() => AuthState._(isLoading: false);

  factory AuthState.authenticated({
    required String userId,
    required String role,
    required String fullName,
  }) => AuthState._(
    isLoading: false,
    userId: userId,
    role: role,
    fullName: fullName,
  );
}
