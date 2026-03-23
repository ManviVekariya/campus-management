import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final email = TextEditingController();
  final password = TextEditingController();

  String role = "student";

  register() async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email.text,
          password: password.text,
        );

    await FirebaseFirestore.instance
        .collection("users")
        .doc(user.user!.uid)
        .set({"email": email.text, "role": role, "createdAt": DateTime.now()});

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: email,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            DropdownButtonFormField(
              value: role,
              decoration: InputDecoration(
                labelText: "Select Role",
                border: OutlineInputBorder(),
              ),
              items: [
                DropdownMenuItem(value: "admin", child: Text("Admin")),
                DropdownMenuItem(value: "mentor", child: Text("Mentor")),
                DropdownMenuItem(value: "student", child: Text("Student")),
              ],
              onChanged: (value) {
                setState(() {
                  role = value!;
                });
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: register, child: Text("Register")),
          ],
        ),
      ),
    );
  }
}
