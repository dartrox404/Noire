import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:noire/core/const/app_sizes.dart';
import 'package:noire/core/extensions/app_extensions.dart';

class CartPageColumn extends StatelessWidget {
  const CartPageColumn({
    super.key,
    required this.heading,
    required this.subtitle,
  });
  final String heading;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          heading,
          style: context.text.bodyMedium?.copyWith(
            fontFamily: 'poppins',
            fontWeight: FontWeight.bold,
            color: context.color.secondary,
          ),
        ),
        const Gap(AppSizes.kspace10),
        Text(
          subtitle,
          style: context.text.bodyMedium?.copyWith(
            fontFamily: 'manrope',
            color: context.color.secondary,
          ),
        ),
      ],
    );
  }
}
