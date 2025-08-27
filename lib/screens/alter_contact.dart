// ignore_for_file: must_be_immutable

import 'package:contact_mannager/services/contact_model.dart';
import 'package:contact_mannager/services/contact_services.dart';
import 'package:flutter/material.dart';

class AlterContact extends StatefulWidget {
  String addEdit;
  String? contactId;
  AlterContact({required this.contactId,required this.addEdit,super.key});
  @override
  State<AlterContact> createState() => _AlterContactState();
}
class _AlterContactState extends State<AlterContact>{
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController phoneNoController;
  late TextEditingController addressController;
  late TextEditingController emailController;
  
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    phoneNoController = TextEditingController();
    addressController = TextEditingController();
    emailController = TextEditingController();
    if (widget.addEdit == "Edit" && widget.contactId != null) {
      _loadContact(widget.contactId!);
    }
  }

  Future<void> _loadContact(String id) async {
    setState(() => isLoading = true);
    try {
      Contact contact = await getContact(id);

      firstNameController.text = contact.firstName;
      lastNameController.text = contact.lastName;
      phoneNoController.text = contact.phoneNo.toString();
      addressController.text = contact.address;
      emailController.text = contact.email;
    } catch (e) {
      debugPrint("Error fetching contact: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneNoController.dispose();
    addressController.dispose();
    emailController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
              TextFormField(
                controller: firstNameController,
                decoration: const InputDecoration(
                  label:Text("First Name"),
                  hintText:"Enter your First Name"
                ),
              ),
               TextFormField(
                controller: lastNameController,
                decoration: const InputDecoration(
                  label:Text("Last Name"),
                  hintText:"Enter your Last Name"
                ),
              ),
              TextFormField(
                controller: phoneNoController,
                decoration: const InputDecoration(
                  label:Text("Phone Number"),
                  hintText:"Enter your Phone Number"
                ),
              ),
              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(
                  label:Text("Address"),
                  hintText:"Enter your Address"
                ),
              ),
               TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  label:Text("Email"),
                  hintText:"Enter your email"
                ),
              ),
              ElevatedButton(
                onPressed: (){
                  if (widget.addEdit=="Add"){
                    postContact(
                      firstNameController.text,
                      lastNameController.text,
                      phoneNoController.text,
                      addressController.text,
                      emailController.text
                    );
                  }
                  else{
                    editContact(
                      widget.contactId!,
                      firstNameController.text,
                      lastNameController.text,
                      phoneNoController.text,
                      addressController.text,
                      emailController.text
                      );
                  }
                }, 
                child: Text("${widget.addEdit} Contact")
              ),
            ],
          ),
        ),
    );
  }
}