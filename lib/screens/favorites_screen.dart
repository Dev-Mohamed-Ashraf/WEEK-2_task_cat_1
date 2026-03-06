import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:week_tow/API/product_model.dart';
import 'package:week_tow/bloc/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:week_tow/screens/widget/app_text.dart';
import 'package:week_tow/theme/app_colors.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites"), centerTitle: true),
      body: BlocBuilder<FavoritesCubit, List<ProductModel>>(
        builder: (context, favorites) {
          if (favorites.isEmpty) {
            return const Center(
              child: AppText(
                text: "No Favorites Yet!",
                color: Colors.black38,
                fontWeight: FontWeight.bold,
                size: 20,
              ),
            );
          }
          return ListView.builder(
            itemCount: favorites.length,
            padding: const EdgeInsets.all(10),
            itemBuilder: (context, index) {
              final item = favorites[index];
              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          item.image,
                          width: 80,
                          height: 80,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              text: item.title,
                              color: AppColors.black,
                              fontWeight: FontWeight.bold,
                              size: 18,
                            ),
                            const SizedBox(height: 5),
                            AppText(
                              text: "\$${item.price}",
                              color: AppColors.red,
                              fontWeight: FontWeight.bold,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          context.read<FavoritesCubit>().removeFavorite(
                            item.id,
                          );
                        },
                        icon: Icon(Icons.close, color: AppColors.red, size: 30),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
