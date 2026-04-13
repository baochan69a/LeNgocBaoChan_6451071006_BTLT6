import 'package:flutter/material.dart';
import 'pick_color_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color selectedColor = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 100, height: 100, color: selectedColor),
            ElevatedButton(
              onPressed: () async {
                final color = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PickColorScreen()),
                );

                if (color != null) {
                  setState(() {
                    selectedColor = color;
                  });
                }
              },
              child: Text("Pick Color"),
            ),
            SizedBox(height: 20),
            Text("6451071006"),
          ],
        ),
      ),
    );
  }
}
