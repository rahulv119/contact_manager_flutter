import 'package:contact_mannager/services/user_model.dart';
import 'package:contact_mannager/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:contact_mannager/screens/contact_list_screen.dart';
import 'package:contact_mannager/screens/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController passwordController;
  final http.Client client = http.Client();
  bool isLoading = false;
  String? errorMessage;
  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    client.close();
    super.dispose();
  }

  Future<void> login() async {
  if (userNameController.text.isEmpty || passwordController.text.isEmpty) {
    setState(() {
      errorMessage = "Username and password cannot be empty";
    });
    return;
  }

  setState(() {
    isLoading = true;
    errorMessage = null;
  });

  try {
    User? user = await getUser(userNameController.text);

    if (user == null) {
      setState(() {
        errorMessage = "User not found";
      });
    } else if (user.password != passwordController.text) {
      setState(() {
        errorMessage = "Incorrect password";
      });
    } else {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => ContactListScreen(userId: user.id)),
      );
    }
  } catch (e) {
    setState(() {
      errorMessage = "Error logging in: $e";
    });
  } finally {
    setState(() {
      isLoading = false;
    });
  }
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
                  obscureText: true,
                  decoration: const InputDecoration(
                    label: Text("Password"),
                    hintText: "Enter your Password",
                  ),
                ),
                if (errorMessage != null)
                  Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: isLoading ? null : login,
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.purple)
                      : const Text("Login"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupScreen()),
                    );
                  },
                  child: Text("Don't have an account? Create one!"),
                ),
              ],
            ),
          ),
        ),
      );
  }
}