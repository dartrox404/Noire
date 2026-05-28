import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:noire/core/const/app_sizes.dart';
import 'package:noire/core/extensions/app_extensions.dart';
import 'package:noire/data/model/winedata.dart';
import 'package:noire/features/widgets/homepage_wine_card.dart';
import 'package:noire/features/widgets/hompage_category.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.secondary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.kspace10,
            horizontal: AppSizes.kspace12,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Iconsax.menu, size: AppSizes.kiconXl),
                  Text(
                    'Browse 👀',
                    style: context.text.bodyLarge?.copyWith(
                      fontFamily: 'poppins',
                    ),
                  ),
                  Icon(Iconsax.search_favorite, size: AppSizes.kiconXl),
                ],
              ),
              const Gap(AppSizes.kspace32),
              HompageCategory(),
              const Gap(AppSizes.kspace32),
              Expanded(
                child: ListView.builder(
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: winelist.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () => context.pushReplacement(
                        '/cart',
                        extra: winelist[index],
                      ),
                      child: HomepageWineCard(x: winelist[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
