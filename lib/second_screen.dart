import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Visual search'), centerTitle: true),
      body: Stack(
        alignment: .center,
        children: [
          Image.asset(
            'assets/images/background.png',
            width: .infinity,
            height: .infinity,
            fit: BoxFit.cover,
          ),
          Column(
            mainAxisAlignment: .center,
            children: [
              Text(
                'Search for an outfit by taking a photo or uploading an image',
                style: TextStyle(color: Colors.white, fontSize: 40),
              ),
            ],
          ),
          Align(
            alignment: .topLeft,
            child: Text(
              'sdnjndsfkjdskjf',
              style: TextStyle(color: Colors.blue, fontSize: 40),
            ),
          ),
        ],
      ),
    );
  }
}
