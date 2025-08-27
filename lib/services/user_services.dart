import 'dart:convert';

import 'package:contact_mannager/services/user_model.dart';
import 'package:http/http.dart' as http;

Future<User?> getUser(String userName) async {
  final response = await http.get(
    Uri.parse('https://contact-manager-flutter-default-rtdb.firebaseio.com/users.json'),
  );

  if (response.statusCode == 200) {
    if (response.body == "null") {
      return null;
    }

    final Map<String, dynamic> usersMap = jsonDecode(response.body);

    for (var entry in usersMap.entries) {
      final user = User.fromJson(entry.value as Map<String, dynamic>,entry.key);
      if (user.userName == userName) {
        return user;
      }
    }

    return null;
  } else {
    throw Exception('Failed to fetch users');
  }
}

Future<User?> verifyUser(String userName, String password) async {
  try {
    User? user = await getUser(userName);
    if (user!.password == password) {
      return user;
    } else {
      return null;
    }
  } catch (e) {
    return null;
  }
}


Future<http.Response> postUser(String userName,String password,String firstName,String lastName,int phoneNo) async {
  Future<bool> usernameExists(String userName) async {
    final url = Uri.parse(
        'https://contact-manager-flutter-default-rtdb.firebaseio.com/users.json?orderBy="userName"&equalTo="$userName"');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data.isNotEmpty;
    } else {
      throw Exception('Failed to check username');
    }
  }
  final exists = await usernameExists(userName);

  if (exists) {
    throw Exception("Username already taken!");
  }

  final url = Uri.parse(
      'https://contact-manager-flutter-default-rtdb.firebaseio.com/users.json');

  final response = await http.post(
    url,
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode({
      'userName': userName,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNo': phoneNo,
    }),
  );
  
  if (response.statusCode != 200) {
    throw Exception("Failed to create user: ${response.body}");
  }
  return response;
}