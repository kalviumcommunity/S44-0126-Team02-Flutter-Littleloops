import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import 'role_router.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final auth = AuthService();

  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();

  String role = "Parent";

  // Parent fields
  final childAge = TextEditingController();

  // Nanny fields
  final experience = TextEditingController();
  final db = DatabaseService();

  void signup() async {
    try {
      final user = await auth.signup(email.text, password.text);

      if (user != null) {
        await db.saveUser(
          uid: user.uid,
          name: name.text,
          email: email.text,
          role: role,
          childAge: role == "Parent" ? childAge.text : null,
          experience: role == "Nanny" ? experience.text : null,
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) =>  RoleRouter()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: email,
                decoration: const InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: password,
                decoration: const InputDecoration(labelText: "Password"),
                obscureText: true,
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField(
                value: role,
                items: const [
                  DropdownMenuItem(value: "Parent", child: Text("Parent")),
                  DropdownMenuItem(value: "Nanny", child: Text("Nanny")),
                ],
                onChanged: (value) {
                  setState(() => role = value!);
                },
                decoration: const InputDecoration(labelText: "Role"),
              ),

              const SizedBox(height: 15),

              if (role == "Parent")
                TextField(
                  controller: childAge,
                  decoration: const InputDecoration(labelText: "Child Age"),
                ),

              if (role == "Nanny")
                TextField(
                  controller: experience,
                  decoration: const InputDecoration(
                    labelText: "Experience (years)",
                  ),
                ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: signup,
                child: const Text("Create Account"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
