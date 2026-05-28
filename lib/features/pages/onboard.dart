import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:noire/core/extensions/app_extensions.dart';

class Onboard extends StatelessWidget {
  const Onboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.primary,
      body: Stack(
        children: [
          Positioned(
            top: 50,
            left: 120,
            child: Text(
              'Survive in the',
              style: context.text.bodyLarge?.copyWith(
                fontFamily: 'poppins',
                color: context.color.secondary.withValues(alpha: .6),
              ),
            ),
          ),
          Positioned(
            top: 50,
            right: 15,
            child: GestureDetector(
              onTap: () => context.go('/home'),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: context.color.secondary.withValues(alpha: .6),
              ),
            ),
          ),
          Positioned(
            top: 80,
            left: 60,
            child: Text(
              'Vandal',
              style: TextStyle(
                fontSize: 72,
                fontFamily: 'gilroy',
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 1,
              ),
            ),
          ),
          Positioned(
            top: 130,
            left: 120,
            child: Text(
              'BAR',
              style: context.text.displayLarge?.copyWith(
                fontFamily: 'proxima',
                color: context.color.secondary,
              ),
            ),
          ),
          Positioned(
            top: 280,
            left: -72,
            child: Image.asset(
              'assets/images/cdf54955d523e5f0ad6a3773004b1ac5-removebg-preview.png',
              color: context.color.secondary.withValues(alpha: .3),
              height: context.height * .7,
            ),
          ),
          Positioned(
            top: 130,
            left: -80,
            child: Image.asset(
              'assets/images/7.webp',
              height: context.height * 1,
            ),
          ),
        ],
      ),
    );
  }
}
