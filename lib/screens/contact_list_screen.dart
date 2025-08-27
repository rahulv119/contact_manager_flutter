import 'package:contact_mannager/screens/contact_screen.dart';
import 'package:flutter/material.dart';
import 'package:contact_mannager/services/contact_model.dart';
import 'package:contact_mannager/services/contact_services.dart';

class ContactListScreen extends StatefulWidget {
  final String userId;
  const ContactListScreen({required this.userId,super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  late Future<List<Contact>> _contactsFuture;

  @override
  void initState() {
    super.initState();
    _contactsFuture = getContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts"),
      ),
      body: FutureBuilder<List<Contact>>(
        future: _contactsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No contacts available"));
          }

          final contacts = snapshot.data!;

          return ListView.builder(
            itemCount: contacts.length,
            itemBuilder: (context, index) {
              final contact = contacts[index];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text("${contact.firstName} ${contact.lastName}"),
                subtitle: Text("${contact.phoneNo}"),
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>ContactScreen(contactId: contact.id)));
                },
              );
            },
          );
        },
      ),
    );
  }
}