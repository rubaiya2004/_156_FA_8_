import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Column and Row Layout'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // 🔹 Row 1 (3 boxes)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildBox('1', Colors.red),
                buildBox('2', Colors.green),
                buildBox('3', Colors.blue),
              ],
            ),

            // 🔹 Large Container
            Container(
              height: 120,
              width: 300,
              color: Colors.orange,
              alignment: Alignment.center,
              child: Text(
                'Large Container',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            // 🔹 Bottom Row (Left & Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildSmallBox('Left', Colors.purple),
                buildSmallBox('Right', Colors.teal),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Top small boxes
  Widget buildBox(String text, Color color) {
    return Container(
      height: 80,
      width: 80,
      color: color,
      alignment: Alignment.center,
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 20)),
    );
  }

  // 🔹 Bottom small boxes
  Widget buildSmallBox(String text, Color color) {
    return Container(
      height: 50,
      width: 120,
      color: color,
      alignment: Alignment.center,
      child: Text(text, style: TextStyle(color: Colors.white, fontSize: 16)),
    );
  }
}
