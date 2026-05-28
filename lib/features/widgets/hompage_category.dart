import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:noire/core/const/app_sizes.dart';
import 'package:noire/core/extensions/app_extensions.dart';
import 'package:noire/data/model/category_lists.dart';

class HompageCategory extends StatefulWidget {
  const HompageCategory({super.key});

  @override
  State<HompageCategory> createState() => _HompageCategoryState();
}

class _HompageCategoryState extends State<HompageCategory> {
  int tracker = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(
        cateogorylist.length,
        (index) => GestureDetector(
          onTap: () {
            setState(() {
              tracker = index;
            });
          },
          child: Column(
            children: [
              AnimatedScale(
                scale: tracker == index ? 1.1 : 1,
                duration: const Duration(milliseconds: 300),
                child: Text(
                  cateogorylist[index],
                  style: context.text.bodyMedium?.copyWith(
                    fontFamily: 'manrope',
                    color: tracker == index
                        ? context.color.onPrimary
                        : context.color.tertiary,
                  ),
                ),
              ),
              const Gap(AppSizes.kspace5),
              Container(
                height: AppSizes.kspace8,
                width: AppSizes.kspace8,
                decoration: BoxDecoration(
                  color: tracker == index
                      ? context.color.onPrimary
                      : context.color.secondary,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
