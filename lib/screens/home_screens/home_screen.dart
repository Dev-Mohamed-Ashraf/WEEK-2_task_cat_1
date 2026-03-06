import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:week_tow/API/product_model.dart';
import 'package:week_tow/bloc/cubit/favorites_cubit/favorites_cubit.dart';
import 'package:week_tow/bloc/cubit/favorites_cubit/products_bloc.dart';
import 'package:week_tow/screens/home_screens/items_screen.dart';
import 'package:week_tow/screens/widget/app_text.dart';
import 'package:week_tow/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is ProductsLoading || state is ProductsInitial) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductsError) {
            return Center(child: Text("Error: ${state.message}"));
          } else if (state is ProductsLoaded) {
            final products = state.products;
            return BlocBuilder<FavoritesCubit, List<ProductModel>>(
              builder: (context, favorites) {
                return ListView(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/logo1.png",
                          width: 35,
                          color: AppColors.red,
                        ),
                        AppText(
                          text: " Cat Shopping",
                          color: AppColors.black,
                          fontWeight: FontWeight.bold,
                          size: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 225,
                          ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        final isFav = context.read<FavoritesCubit>().isFavorite(
                          product.id,
                        );
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ItemsScreen(dataItems: product),
                              ),
                            );
                          },
                          child: Card(
                            color: AppColors.redBac,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Container(
                                    height: 120,
                                    width: double.infinity,
                                    alignment: Alignment.center,
                                    child: Image.network(
                                      product.image,
                                      width: 80,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  AppText(
                                    text: product.title,
                                    color: AppColors.white,
                                    fontWeight: null,
                                    overflow: TextOverflow.ellipsis,
                                    size: 20,
                                  ),
                                  AppText(
                                    text: product.description,
                                    color: AppColors.grey!,
                                    fontWeight: null,
                                    size: 15,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        text: "\$${product.price}",
                                        color: AppColors.red,
                                        fontWeight: null,
                                        size: 20,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          context
                                              .read<FavoritesCubit>()
                                              .toggleFavorite(product);
                                        },
                                        child: Icon(
                                          Icons.favorite,
                                          color: isFav
                                              ? AppColors.red
                                              : AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            );
          }
          return const Center(child: Text("No products found"));
        },
      ),
    );
  }
}
