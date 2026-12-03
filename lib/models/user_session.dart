class UserSession {
  final String userId;
  final String lastLogin;
  UserSession({required this.userId, required this.lastLogin});
  Map<String, dynamic> toMap() => {'userId': userId, 'lastLogin': lastLogin};
  factory UserSession.fromMap(Map<dynamic, dynamic> m) => UserSession(userId: m['userId']?.toString() ?? 'owner', lastLogin: m['lastLogin']?.toString() ?? '');
}
