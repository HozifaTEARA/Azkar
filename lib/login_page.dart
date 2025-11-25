
import 'package:flutter/material.dart';
import 'register_page.dart';
import 'home.dart';
import 'user_data.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String email = '';
  String password = '';
  String message = '';

  void login() {
    setState(() {
      bool found = false;

      for (var user in users) {
        if (user.email == email && user.password == password) {
          found = true;

        }
      }

      if (found) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      } else {
        message = "Account not found!";
      }
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to azkar '),
        centerTitle: true,
      ),
      body:
      Padding(
        padding: const EdgeInsets.only(top: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 18.0,
                    color: Colors.deepPurple,
                  ),
                ),
              ),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Email:',
                    style: TextStyle(fontSize: 18.0),
                  ),
                ),
                SizedBox(
                  width: 220,
                  height: 45,
                  child: TextField(
                    onChanged: (text) => email = text,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15.0),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Password:',
                    style: TextStyle(fontSize: 18.0),
                  ),
                ),
                SizedBox(
                  width: 220,
                  height: 45,
                  child: TextField(
                    obscureText: true,
                    onChanged: (text) => password = text,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25.0),


            ElevatedButton(
              onPressed: login,
              child: const Text(
                'LOGIN',
                style: TextStyle(fontSize: 20.0),
              ),
            ),

            const SizedBox(height: 10.0),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegisterPage(),
                  ),
                );
              },
              child: const Text(
                "Don't have an account? Register",
                style: TextStyle(fontSize: 16.0, color: Colors.blue),
              ),
            ),

            const SizedBox(height: 20.0),
          ],
        ),
      ),

    );
  }
}
