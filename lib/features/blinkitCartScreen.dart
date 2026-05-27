import 'package:dowld/contant/bottomNavigationBar.dart';
import 'package:dowld/cubit/cubitState/themeCubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../cubit/authState/homeState.dart';
import '../cubit/authState/productState.dart';
import '../cubit/cubitState/homeCubit.dart';
import '../cubit/cubitState/productCubit.dart';
import '../cubit/cubitState/searchCubit.dart';
import '../cubit/authState/searchState.dart';

class BlinkitCartScreen extends StatefulWidget {
  const BlinkitCartScreen({super.key});

  @override
  State<BlinkitCartScreen> createState() => _BlinkitCartScreenState();
}

class _BlinkitCartScreenState extends State<BlinkitCartScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().getBestsellerProducts();
  }
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    const redColor = Color(0xFFED3237);

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool dark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system &&
                MediaQuery.of(context).platformBrightness == Brightness.dark);

        return Scaffold(
          backgroundColor: dark ? const Color(0xFF0F0F0F) : Colors.white,
          body: BlocBuilder<HeaderCubit, HeaderState>(
            builder: (context, headerState) {
              if (headerState is HeaderLoading) {
                return const Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ],
                  ),
                );
              } else if (headerState is HeaderLoaded) {
                return BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, searchState) {
                    final data = headerState.data;
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          AnimatedContainer(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                            duration: const Duration(milliseconds: 400),
                            decoration: BoxDecoration(
                                color: dark
                                    ? const Color(0xFF1E1E1E)
                                    : const Color(0XFFF7CB45)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SafeArea(
                                    bottom: false, child: SizedBox.shrink()),
                                Text("Blinkit",
                                    style: GoogleFonts.poppins(
                                        color:
                                            dark ? Colors.white : Colors.black,
                                        fontWeight: FontWeight.w700,fontSize: 12)),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(data.deliveryTime,
                                        style: GoogleFonts.poppins(
                                            fontSize: 20,
                                            color: dark
                                                ? Colors.white
                                                : Colors.black,
                                            fontWeight: FontWeight.w700)
                                    ),
                                    CircleAvatar(
                                      radius: 17,
                                      backgroundColor:
                                          dark ? Colors.white24 : Colors.black,
                                      backgroundImage: data.avatar.isNotEmpty
                                          ? NetworkImage(data.avatar)
                                          : null,
                                      child: data.avatar.isEmpty
                                          ? Icon(Icons.person,
                                              color: dark
                                                  ? Colors.white
                                                  : Colors.black,
                                        size: 17,
                                              )
                                          : null,
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text("${data.addressLabel} - ",
                                        style: GoogleFonts.poppins(
                                            color: dark
                                                ? Colors.white
                                                : Colors.black,
                                            fontWeight: FontWeight.w700,fontSize: 12)),
                                    Expanded(
                                        child: Text(data.fullAddress,
                                            style: GoogleFonts.poppins(
                                                color: dark
                                                    ? Colors.white70
                                                    : Colors.black,fontSize: 12,fontWeight: FontWeight.w400),
                                            overflow: TextOverflow.ellipsis)),
                                    Expanded(
                                      child: Icon(Icons.keyboard_arrow_down,
                                          color:
                                              dark ? Colors.white : Colors.black),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                _buildSearchBar(
                                    context, searchState, redColor, dark),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),
                          _buildEmptyCartSection(dark),
                          const SizedBox(height: 25),
                          _buildBestsellersSection(screenWidth, dark),
                        ],
                      ),
                    );
                  },
                );
              }
              return Center(
                  child: Text("Error loading header data",
                      style: TextStyle(
                          color: dark ? Colors.white : Colors.black)));
            },
          ),
        );
      },
    );
  }

  Widget _buildSearchBar(
      BuildContext context, SearchState state, Color redColor, bool dark) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Icon(Icons.search, color: dark ? Colors.white60 : Colors.black54),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              style: TextStyle(color: dark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                hintText: state.currentPlaceholder ?? "Search anything...",
                border: InputBorder.none,
                hintStyle: TextStyle(
                    color: dark ? Colors.grey.shade500 : Colors.grey,
                    fontSize: 14),
              ),
            ),
          ),
          SizedBox(
            height: 30,
            child: VerticalDivider(
              width: 20,
              thickness: 1,
              color: dark ? Colors.white30 : Colors.black,
            ),
          ),
          Icon(Icons.mic_none, color: dark ? Colors.white60 : Colors.black54),
          const SizedBox(width: 12),
        ],
      ),
    );
  }

  Widget _buildEmptyCartSection(bool dark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            "assets/images/shopingCart.png",
            height: 140,
            width: 140,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 20),
          Text(
            "Reordering will be easy",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: dark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 2),
          SizedBox(
            width: 280,
            child: Text(
              "Items you order will show up here so you can buy them again easily.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                height: 1.5,
                color: dark ? Colors.white60 : Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBestsellersSection(double screenWidth, bool dark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Bestsellers",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: dark ? Colors.white : Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return SizedBox(
                height: 230,
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: dark ? Colors.green : Colors.white,
                        strokeWidth: 2,
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is ProductLoaded) {
              final products = state.products;

              if (products.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text("No bestsellers available",
                      style: TextStyle(
                          color: dark ? Colors.white60 : Colors.black)),
                );
              }
              return SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final item = products[index];
                    return _buildProductCard(
                      imageUrl: item.image,
                      title: item.name,
                      price: item.price,
                      timeMins: item.deliveryTimeMins,
                      canAdd: true,
                      screenWidth: screenWidth,
                      isNetworkImage: true,
                      item: item,
                      dark: dark,
                    );
                  },
                ),
              );
            } else if (state is ProductError) {
              return Center(
                  child: Text("Error: ${state.message}",
                      style:
                          TextStyle(color: dark ? Colors.red : Colors.black)));
            }
            return const SizedBox();
          },
        ),
      ],
    );
  }

  Widget _buildProductCard({
    required dynamic item,
    required String imageUrl,
    required String title,
    required int price,
    required int timeMins,
    required bool canAdd,
    required double screenWidth,
    required bool dark,
    bool isNetworkImage = false,
  }) {
    return Container(
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              if (canAdd)
                Positioned(
                  bottom: -13,
                  right: 1,
                  child: GestureDetector(
                    onTap: () {
                      context.read<ProductCubit>().addToCart(item);
                      print("Button Clicked for: $title");

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("$title added to cart!"),
                            duration: const Duration(seconds: 1),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: dark ? const Color(0xFF2C2C2C) : Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.green, width: 1),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 4)
                        ],
                      ),
                      child: const Text(
                        "ADD",
                        style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                            fontSize: 11),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
