import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';
import 'package:noire/core/const/app_sizes.dart';
import 'package:noire/core/extensions/app_extensions.dart';
import 'package:noire/data/model/cart_detals.dart';
import 'package:noire/data/model/winedata.dart';
import 'package:noire/features/widgets/cart_page_column.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key, required this.x, this.title, this.subtitle});
  final Winedata x;

  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.primary,
      body: Stack(
        children: [
          Positioned(top: 80, right: -125, child: Image.asset(x.image)),
          Positioned(
            top: 50,
            left: 20,
            child: Icon(Icons.arrow_back, color: context.color.secondary),
          ),
          Positioned(
            top: 100,
            left: 20,
            child: Text(
              x.brandname,
              style: context.text.displayLarge?.copyWith(
                fontFamily: 'poppins',
                color: context.color.secondary,
              ),
            ),
          ),
          Positioned(
            top: 230,
            left: 20,
            child: Text(
              x.reviewstar,
              style: context.text.bodyMedium?.copyWith(
                fontFamily: 'poppins',
                color: context.color.secondary,
              ),
            ),
          ),
          Positioned(
            top: 230,
            left: 100,
            child: Text(
              x.review,
              style: context.text.bodyMedium?.copyWith(
                fontFamily: 'manrope',
                color: context.color.secondary,
              ),
            ),
          ),
          Positioned(
            top: 300,
            left: 20,
            child: CartPageColumn(
              heading: "Service temperature",
              subtitle: "11°C",
            ),
          ),
          Positioned(
            top: 380,
            left: 20,
            child: CartPageColumn(
              heading: "Food Pairings",
              subtitle: "Cheesecake,\ncreamy desserts.",
            ),
          ),
          Positioned(
            top: 470,
            left: 20,
            child: CartPageColumn(
              heading: "Grapes",
              subtitle: "Gewürztraminer,\nChenin Blanc.",
            ),
          ),
          Positioned(
            bottom: 200,
            left: 20,
            child: Text(
              x.price,
              style: context.text.titleLarge?.copyWith(
                fontFamily: 'sfpro',
                color: context.color.secondary,
              ),
            ),
          ),
          Positioned(
            bottom: 140,
            left: 140,
            child: Container(
              decoration: BoxDecoration(
                color: context.color.onPrimary,
                borderRadius: BorderRadius.circular(AppSizes.kradiusMd),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.kspace8),
                child: Icon(Icons.favorite, color: context.color.primary),
              ),
            ),
          ),
          Positioned(
            bottom: 140,
            left: 20,
            child: Container(
              width: context.width * .3,
              decoration: BoxDecoration(
                color: context.color.onPrimary,
                borderRadius: BorderRadius.circular(AppSizes.kradiusMd),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Iconsax.minus),
                    const Gap(AppSizes.kspace5),
                    Text(
                      "02",
                      style: context.text.bodyMedium?.copyWith(
                        fontFamily: 'sfpro',
                      ),
                    ),
                    const Gap(AppSizes.kspace5),
                    Icon(Iconsax.add),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 20,
            child: Container(
              width: context.width * .9,
              decoration: BoxDecoration(
                color: context.color.secondary,
                borderRadius: BorderRadius.circular(AppSizes.kradiusMd),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSizes.kspace10,
                  horizontal: AppSizes.kspace12,
                ),
                child: Center(
                  child: Text(
                    'Add to Cart',
                    style: context.text.bodyLarge?.copyWith(
                      fontFamily: 'manrope',
                      color: context.color.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
