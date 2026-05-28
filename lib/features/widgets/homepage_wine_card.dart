import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:noire/core/const/app_sizes.dart';
import 'package:noire/core/extensions/app_extensions.dart';
import 'package:noire/data/model/winedata.dart';

class HomepageWineCard extends StatelessWidget {
  const HomepageWineCard({super.key, required this.x});
  final Winedata x;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 236,
      margin: const EdgeInsets.only(bottom: AppSizes.kspace8),
      width: context.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.kradiusXl),
        color: context.color.secondary,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.06),
            blurRadius: 6,
            spreadRadius: -4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            bottom: 0,
            child: Transform.rotate(
              angle: 90,
              child: Image.asset(
                'assets/images/cdf54955d523e5f0ad6a3773004b1ac5-removebg-preview.png',
                color: context.color.tertiary.withValues(alpha: .3),
                height: 200,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: -20,
            child: Image.asset(x.image, height: 280),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSizes.kspace10,
              horizontal: AppSizes.kspace12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(x.reviewstar),
                    const Gap(AppSizes.kspace5),
                    Text(
                      x.review,
                      style: context.text.bodyMedium?.copyWith(
                        fontFamily: 'poppins',
                      ),
                    ),
                  ],
                ),
                const Gap(AppSizes.kspace8),
                Text(
                  x.brandname,
                  style: context.text.headlineLarge?.copyWith(
                    fontFamily: 'poppins',
                  ),
                ),
                const Gap(AppSizes.kspace8),
                Text(
                  x.price,
                  style: context.text.bodyMedium?.copyWith(
                    fontFamily: 'manrope',
                  ),
                ),
                const Gap(AppSizes.kspace32),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: context.color.primary.withValues(alpha: .2),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.kradiusLg),
                    ),
                  ),
                  onPressed: () {},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.kspace12,
                    ),
                    child: Text(
                      'Buy',
                      style: context.text.bodyMedium?.copyWith(
                        fontFamily: 'poppins',
                      ),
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
