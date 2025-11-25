import 'package:flutter/material.dart';
import 'azkar_lists.dart';

import 'DonePage.dart';
class AzkarPage extends StatefulWidget {
  final String title;
  const AzkarPage({super.key, required this.title});

  @override
  State<AzkarPage> createState() => _AzkarPageState();
}

class _AzkarPageState extends State<AzkarPage> {
  late List<Item> azkarList;

  @override
  void initState() {
    azkarList = widget.title.contains("الصباح")
        ? List<Item>.from(morningAzkar)
        : List<Item>.from(eveningAzkar);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.restore),
            tooltip: "Reset selection",
            onPressed: () {
              setState(() {
                for (var item in azkarList) {
                  item.checked = false;
                }
              });
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: azkarList.length,
        itemBuilder: (context, index) {
          final item = azkarList[index];


          if (item.checked)
            return Container();

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                color: widget.title.contains("المساء")
                    ? const Color(0xFFE8D8FF)
                    : const Color(0xFFF0F0F0),
              ),
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                        color: Colors.red,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.text,
                    style: const TextStyle(fontSize: 20, height: 1.6),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.details,
                    style: const TextStyle(color: Colors.green, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Checkbox(
                    value: item.checked,
                    onChanged: (value) {
                      setState(() {
                        item.checked = value!;


                        if (azkarList.every((e) => e.checked)) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DonePage(),
                            ),
                          );
                        }
                      });
                    },
                  ),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
