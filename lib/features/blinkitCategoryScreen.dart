import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../cubit/authState/homeState.dart';
import '../cubit/authState/searchState.dart';
import '../cubit/cubitState/homeCubit.dart';
import '../cubit/cubitState/searchCubit.dart';
import '../cubit/cubitState/groceryCubit.dart';
import '../cubit/authState/groceryState.dart';
import '../cubit/cubitState/themeCubit.dart';

const Color PRIMARY_YELLOW = Color(0XFFF7CB45);

class BlinkitCategoryScreen extends StatelessWidget {
  const BlinkitCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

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
                    child: CircularProgressIndicator(color: PRIMARY_YELLOW));
              }

              if (headerState is HeaderLoaded) {
                final data = headerState.data;

                return BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, searchState) {
                    return Column(
                      children: [
                        _buildHeader(
                            context, data, searchState, screenWidth, dark),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Text(
                                    "Grocery & Kitchen",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: dark ? Colors.white : Colors.black,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                ),
                                _buildGroceryGrid(screenWidth, dark),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Text(
                                    "Snacks & Drinks",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: dark ? Colors.white : Colors.black,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                ),
                                _buildGroceryGrid(screenWidth, dark),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16),
                                  child: Text(
                                    "Household Essentials",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: dark ? Colors.white : Colors.black,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                ),
                                _buildGroceryGrid(screenWidth, dark),
                              ],
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildHeader(BuildContext context, dynamic data,
      SearchState searchState, double screenWidth, bool dark) {
    return AnimatedContainer(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      duration: const Duration(milliseconds: 400),
      decoration:
          BoxDecoration(color: dark ? const Color(0xFF1E1E1E) : PRIMARY_YELLOW),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SafeArea(bottom: false, child: SizedBox.shrink()),
          Text("Blinkit",
              style: GoogleFonts.poppins(
                  color: dark ? Colors.white : Colors.black,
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
                      fontWeight: FontWeight.w700)),
              CircleAvatar(
                radius: 17,
                backgroundColor: dark ? Colors.white24 : Colors.black,
                backgroundImage:
                    data.avatar.isNotEmpty ? NetworkImage(data.avatar) : null,
                child: data.avatar.isEmpty
                    ? Icon(Icons.person,
                        color: dark ? Colors.black : Colors.white, size: 17)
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
                    color: dark ? Colors.white : Colors.black),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSearchBar(context, searchState, dark),
        ],
      ),
    );
  }

  Widget _buildGroceryGrid(double screenWidth, bool dark) {
    return BlocBuilder<GroceryCubit, GroceryState>(
      builder: (context, state) {
        if (state is GroceryLoading) {
          return const SizedBox(
              height: 200, child: Center(child: CircularProgressIndicator()));
        }
        if (state is GroceryLoaded) {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            shrinkWrap: true,
            physics: const ScrollPhysics(),
            itemCount: state.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 3,
              crossAxisSpacing: 1,
              childAspectRatio: 0.7,
            ),
            itemBuilder: (context, index) {
              final grocery = state.categories[index];
              return _buildSmallCat(
                  grocery.title, grocery.image, screenWidth, dark);
            },
          );
        }
        return SizedBox(
            height: 100,
            child: Center(
                child: Text("No Data",
                    style: TextStyle(
                        color: dark ? Colors.white60 : Colors.black))));
      },
    );
  }

  Widget _buildSmallCat(
      String title, String imageUrl, double screenWidth, bool dark) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Container(
            width: 71,
            height: 78,
            decoration: BoxDecoration(
              color: dark ? const Color(0xFF2C2C2C) : const Color(0XFFD9EBEB),
              borderRadius: BorderRadius.circular(12),
              border: dark
                  ? Border.all(color: Colors.grey.shade800, width: 0.5)
                  : null,
            ),
            padding: const EdgeInsets.all(12),
            child: Image.network(
              imageUrl,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(Icons.category,
                  size: 20, color: dark ? Colors.white60 : Colors.black54),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: dark ? Colors.white70 : Colors.black),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, SearchState state, bool dark) {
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
                color: dark ? Colors.white30 : Colors.black26),
          ),
          Icon(Icons.mic_none, color: dark ? Colors.white60 : Colors.black54),
          const SizedBox(width: 12),
        ],
      ),
    );
  }
}
