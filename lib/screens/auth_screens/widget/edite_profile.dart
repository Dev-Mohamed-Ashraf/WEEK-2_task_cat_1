import 'package:flutter/material.dart';
import 'package:week_tow/screens/widget/app_text.dart';
import 'package:week_tow/theme/app_colors.dart';

class EditeProfile extends StatelessWidget {
  const EditeProfile({super.key, required this.gmail, required this.icons});
  final String gmail;
  final Icon icons;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.blue0,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  height: 50,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceBetween,
                    children: [
                      AppText(
                        text: gmail,
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                        size: 20,
                      ),
                      icons
                    ],
                  ),
                ),
    );
  }
}