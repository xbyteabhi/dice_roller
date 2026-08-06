import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/github_user.dart';

class GithubService {

  Future<GithubUser> getProfile(String username) async {

final apiUrl = "https://api.github.com/users/$username";

    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return GithubUser.fromJson(json);
    } else {
      throw Exception("Failed to load GitHub profile");
    }

  }
}
