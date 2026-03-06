import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:week_tow/API/product_model.dart';
import 'package:week_tow/bloc/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:week_tow/screens/widget/app_text.dart';
import 'package:week_tow/theme/app_colors.dart';

class ItemsScreen extends StatefulWidget {
  const ItemsScreen({super.key, required this.dataItems});
  final ProductModel dataItems;

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, List<ProductModel>>(
      builder: (context, favorites) {
        final isFavorite = context.read<FavoritesCubit>().isFavorite(
          widget.dataItems.id,
        );
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: AppColors.red,
            iconTheme: IconThemeData(color: AppColors.white),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/logo1.png",
                  width: 35,
                  color: AppColors.white,
                ),
                AppText(
                  text: " Cat Shopping",
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                  size: 20,
                ),
              ],
            ),
          ),
          body: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(30),
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.redBac),
                child: Image.network(
                  widget.dataItems.image,
                  height: 250,
                  fit: BoxFit.fitHeight,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.grey,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 5,
                        blurStyle: BlurStyle.solid,
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: AppText(
                            text: widget.dataItems.title,
                            color: AppColors.black,
                            fontWeight: FontWeight.bold,
                            size: 25,
                          ),
                        ),
                        const SizedBox(height: 10),
                        AppText(
                          text: "\$${widget.dataItems.price}",
                          color: AppColors.red,
                          fontWeight: FontWeight.bold,
                          size: 25,
                        ),
                        const SizedBox(height: 20),
                        AppText(
                          text: "Description",
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          size: 25,
                        ),
                        const SizedBox(height: 10),
                        AppText(
                          text: widget.dataItems.description,
                          maxLines: isExpanded ? null : 3,
                          overflow: isExpanded
                              ? TextOverflow.visible
                              : TextOverflow.ellipsis,
                          color: AppColors.black,
                          fontWeight: null,
                          size: 20,
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isExpanded = !isExpanded;
                            });
                          },
                          child: AppText(
                            text: isExpanded ? "Read Less" : "Read More",
                            color: AppColors.red,
                            fontWeight: FontWeight.bold,
                            size: 20,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isFavorite
                                ? AppColors.redBac
                                : AppColors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          onPressed: () {
                            context.read<FavoritesCubit>().toggleFavorite(
                              widget.dataItems,
                            );
                          },
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: isFavorite
                                      ? "Remove from Fav "
                                      : "Add To Favorite ",
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                  size: 30,
                                ),
                                const Icon(
                                  Icons.favorite,
                                  size: 25,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
