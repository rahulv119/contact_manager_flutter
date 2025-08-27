import 'dart:convert';

import 'package:contact_mannager/services/contact_model.dart';
import 'package:http/http.dart' as http;

Future<List<Contact>> getContacts() async {
  final response = await http.get(
    Uri.parse('https://contact-manager-flutter-default-rtdb.firebaseio.com/contacts.json'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body) as Map<String, dynamic>;

    return data.entries.map((entry) {
      final id = entry.key;
      final contactData = entry.value as Map<String, dynamic>;
      return Contact.fromJson(contactData, id);
    }).toList();
  }
     else {
    throw Exception('Failed to load contacts');
  }
}

Future<Contact> getContact(String id) async {
  final response = await http.get(
    Uri.parse('https://contact-manager-flutter-default-rtdb.firebaseio.com/contacts/$id.json'),
  );

  return Contact.fromJson(jsonDecode(response.body) as Map<String,dynamic>,id);
}

Future<http.Response> postContact(String firstName,String lastName,String phoneNo,String address,String email) {
  return http.post(
    Uri.parse('https://contact-manager-flutter-default-rtdb.firebaseio.com/contacts.json'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, dynamic>{'firstName': firstName, 'lastName': lastName, 'phoneNo': phoneNo,'address': address,'email': email,}),
  );
}

Future<http.Response> editContact(String contactId,String firstName,String lastName,String phoneNo,String address,String email) {
  return http.post(
    Uri.parse('https://contact-manager-flutter-default-rtdb.firebaseio.com/contacts/$contactId.json'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, dynamic>{'firstName': firstName, 'lastName': lastName, 'phoneNo': phoneNo,'address': address,'email': email}),
  );
}