import 'package:flutter/material.dart';
import 'package:week_tow/screens/widget/app_text.dart';
import 'package:week_tow/theme/app_colors.dart';

class CartContainer extends StatelessWidget {
  const CartContainer({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });
  final String image;
  final String name;
  final String price;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.redBac,
            borderRadius: BorderRadius.circular(15),
          ),
          height: 150,
          width: 150,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.network(image, width: 60),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8),
                width: double.infinity,
                child: Column(
                  spacing: 2,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: name,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                      size: 15,
                    ),
                    AppText(
                      text: price,
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                      size: 15,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
