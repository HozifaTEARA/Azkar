import 'package:flutter/material.dart';
import 'azkar_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // لتظهر الخلفية تحت الـ AppBar
      appBar: AppBar(
        title: const Text(
          'الصفحة الرئيسية',
          style: TextStyle(fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF90CAF9),

      ),
      body: Stack(
        children: [

          SizedBox.expand(
            child: Image.asset(
              "assets/img1.jpg",
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 260,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA7DCCF),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AzkarPage(
                            title: "أذكار الصباح",
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "أذكار الصباح",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: 260,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE7C7F5),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AzkarPage(
                            title: "أذكار المساء",
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "أذكار المساء",
                      style: TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
