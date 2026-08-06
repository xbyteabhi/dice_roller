class GithubUser {
  final String login;
  final String name;
  final String avatarUrl;
  final String bio;
  final String profileUrl;

  const GithubUser({
    required this.login,
    required this.name,
    required this.avatarUrl,
    required this.bio,
    required this.profileUrl,
  });

  factory GithubUser.fromJson(Map<String, dynamic> json) {
    return GithubUser(
      login: json["login"] ?? "",
      name: json["name"] ?? json["login"] ?? "",
      avatarUrl: json["avatar_url"] ?? "",
      bio: json["bio"] ?? "",
      profileUrl: json["html_url"] ?? "",
    );
  }
}
