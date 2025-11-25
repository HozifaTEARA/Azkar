import 'package:flutter/material.dart';
import 'login_page.dart';
import 'user_data.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String username = '';
  String email = '';
  String password = '';
  String confirmPassword = '';
  String gender = 'Male';
  String country = 'Lebanon';
  bool notifications = false;
  String message = '';

  void register() {
    setState(() {
      if (username.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty) {
        message = "Please fill all fields";
      } else if (password != confirmPassword) {
        message = "Passwords do not match";
      } else {

        users.add(
          UserItem(
            username: username,
            email: email,
            password: password,
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Page'),
        centerTitle: true,
      ),
      body:

         Padding(
          padding: const EdgeInsets.only(top: 30.0),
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
                    textAlign: TextAlign.center,
                  ),
                ),

              buildInputRow('Username:', (text) => username = text),
              buildInputRow('Email:', (text) => email = text),
              buildInputRow('Password:', (text) => password = text, obscure: true),
              buildInputRow('Confirm:', (text) => confirmPassword = text, obscure: true),

              const SizedBox(height: 10.0),
              Row(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Gender:', style: TextStyle(fontSize: 18.0)),
                  SizedBox(width: 80,),
                  Radio<String>(
                    value: 'Male',
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value!;
                      });
                    },
                  ),

                  const Text('Male'),
                  SizedBox(width: 50,),
                  Radio<String>(
                    value: 'Female',
                    groupValue: gender,
                    onChanged: (value) {
                      setState(() {
                        gender = value!;
                      });
                    },
                  ),
                  const Text('Female'),
                ],
              ),

              const SizedBox(height: 10.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 120,
                    child: Text('Country:', style: TextStyle(fontSize: 18.0)),
                  ),
                  SizedBox(
                    width: 220,
                    height: 45,
                    child: DropdownButtonFormField<String>(
                      value: country,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Lebanon', child: Text('Lebanon')),
                        DropdownMenuItem(value: 'Syria', child: Text('Syria')),
                        DropdownMenuItem(value: 'Jordan', child: Text('Jordan')),
                        DropdownMenuItem(value: 'Egypt', child: Text('Egypt')),
                      ],
                      onChanged: (value) {
                        setState(() {
                          country = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),



              const SizedBox(height: 15.0),


              ElevatedButton(
                onPressed: register,
                child: const Text(
                  'REGISTER',
                  style: TextStyle(fontSize: 20.0),
                ),
              ),

              const SizedBox(height: 10.0),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Already have an account? Login',
                  style: TextStyle(fontSize: 16.0, color: Colors.blue),
                ),
              ),

              const SizedBox(height: 20.0),
            ],
          ),
        ),
    );
  }


  Widget buildInputRow(String label, Function(String) onChanged, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontSize: 18.0),
            ),
          ),
          SizedBox(
            width: 220,
            height: 40,
            child: TextField(
              obscureText: obscure,
              onChanged: onChanged,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding:
                EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
