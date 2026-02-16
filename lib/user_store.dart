import 'package:flutter/material.dart';
import 'user_store.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailC = TextEditingController();
  final passC = TextEditingController();

  void registerUser() {
    UserStore.addUser(emailC.text, passC.text);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registered Successfully")),
    );

    Navigator.pop(context); // back to login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffcfd6e0),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: const Color(0xffe9edf3),
            borderRadius: BorderRadius.circular(35),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Create Account",
                  style: TextStyle(fontSize: 22)),

              const SizedBox(height: 20),

              _input(emailC, "Email"),
              const SizedBox(height: 15),
              _input(passC, "Password"),

              const SizedBox(height: 20),

              InkWell(
                onTap: registerUser,
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Center(
                      child: Text("Register",
                          style: TextStyle(color: Colors.white))),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _input(TextEditingController c, String hint) {
    return TextField(
      controller: c,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
