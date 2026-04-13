import 'package:flutter/material.dart';
import '../models/color_model.dart';

class PickColorScreen extends StatelessWidget {
  final List<ColorModel> colors = [
    ColorModel("Red", Colors.red),
    ColorModel("Blue", Colors.blue),
    ColorModel("Green", Colors.green),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pick Color")),
      body: ListView(
        children: colors.map((c) {
          return ListTile(
            title: Text(c.name),
            trailing: CircleAvatar(backgroundColor: c.color),
            onTap: () {
              Navigator.pop(context, c.color);
            },
          );
        }).toList(),
      ),
    );
  }
}
