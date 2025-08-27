import 'package:contact_mannager/screens/login_screen.dart';
import 'package:contact_mannager/services/user_services.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController passwordController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController phoneNoController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    phoneNoController = TextEditingController();
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    phoneNoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Manager")),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: userNameController,
                decoration: const InputDecoration(
                  label: Text("Username"),
                  hintText: "Enter your Username",
                ),
              ),
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  label: Text("Password"),
                  hintText: "Enter your Password",
                ),
              ),
              TextFormField(
                controller: confirmPasswordController,
                decoration: const InputDecoration(
                  label: Text("Confirm Password"),
                  hintText: "Confirm your Password",
                ),
              ),
              TextFormField(
                controller: firstNameController,
                decoration: const InputDecoration(
                  label: Text("First Name"),
                  hintText: "Enter your First Name",
                ),
              ),
              TextFormField(
                controller: lastNameController,
                decoration: const InputDecoration(
                  label: Text("Last Name"),
                  hintText: "Enter your Last Name",
                ),
              ),
              TextFormField(
                controller: phoneNoController,
                decoration: const InputDecoration(
                  label: Text("Phone Number"),
                  hintText: "Enter your Phone Number",
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  postUser(
                    userNameController.text,
                    passwordController.text,
                    firstNameController.text,
                    lastNameController.text,
                    int.parse(phoneNoController.text),
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text("Sign Up"),
              ),
              TextButton(
                onPressed: () async {
                  try {
                    final response = await postUser(
                      userNameController.text,
                      passwordController.text,
                      firstNameController.text,
                      lastNameController.text,
                      int.parse(phoneNoController.text),
                    );
                    if (!mounted) return;
                    if (response.statusCode == 200) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Failed to save user: ${response.body}",
                          ),
                        ),
                      );
                    }
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Error: $e")));
                  }
                },
                child: Text("Already have an account?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}