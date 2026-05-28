import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: Transform.rotate(
              angle: 16,
              child: Image.asset(
                'assets/images/cdf54955d523e5f0ad6a3773004b1ac5-removebg-preview.png',
              ),
            ),
          ),
          Positioned(
            right: 0,
            top: 100,
            child: Image.asset('assets/images/3.webp'),
          ),
        ],
      ),
    );
  }
}
