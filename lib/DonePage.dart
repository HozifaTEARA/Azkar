import 'package:flutter/material.dart';
import 'home.dart';

class DonePage extends StatelessWidget {
  const DonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("أذكار")),
      body: Center(
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "أحسنت! لقد أتممت أذكارك اليوم",
              style: TextStyle(
                fontSize: 22,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },

              child: const Text("العودة للصفحة الرئيسية"),
            ),

          ],
        ),
      ),
    );
  }
}
