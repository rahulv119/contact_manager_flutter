// ignore_for_file: must_be_immutable

import "package:flutter/material.dart";
import "package:contact_mannager/services/contact_model.dart";
import "package:contact_mannager/services/contact_services.dart";

class ContactScreen extends StatefulWidget {
  String contactId;
  ContactScreen({required this.contactId,super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Contact Manager")),
        body: FutureBuilder<List<Contact>>(
          future: getContacts(),
          builder: (context, snapshot) {
            final contactList = snapshot.data!;
            return ListView.builder(
              itemCount: contactList.length,
              itemBuilder: (context, index) {
                final c = contactList[index];
                return ListTile(
                  title: Text("${c.firstName} ${c.lastName}"),
                  subtitle: Text(c.phoneNo.toString()),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
