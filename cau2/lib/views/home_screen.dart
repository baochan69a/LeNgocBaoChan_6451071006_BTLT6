import 'package:flutter/material.dart';
import '../utils/validators.dart';

class HomeScreen extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController controller = TextEditingController();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: controller,
                decoration: InputDecoration(labelText: "Nhập tên"),
                validator: Validators.validateName,
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pushNamed(
                      context,
                      '/profile',
                      arguments: controller.text,
                    );
                  }
                },
                child: Text("Go to Profile"),
              ),
              SizedBox(height: 20),
              Text("6451071006"),
            ],
          ),
        ),
      ),
    );
  }
}
