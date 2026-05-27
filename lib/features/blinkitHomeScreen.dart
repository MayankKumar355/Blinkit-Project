import 'dart:async';
import 'package:dowld/cubit/authState/groceryState.dart';
import 'package:dowld/features/blinkitAccountScreen.dart';
import 'package:dowld/features/widgets/BlinkitAiMicSheet.dart';
import 'package:dowld/features/widgets/showBottomModalSheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../cubit/authState/categoryState.dart';
import '../cubit/authState/homeState.dart';
import '../cubit/authState/productState.dart';
import '../cubit/authState/searchState.dart';
import '../cubit/cubitState/categoryCubit.dart';
import '../cubit/cubitState/groceryCubit.dart';
import '../cubit/cubitState/homeCubit.dart';
import '../cubit/cubitState/productCubit.dart';
import '../cubit/cubitState/searchCubit.dart';
import '../cubit/cubitState/themeCubit.dart';
import '../main.dart';
import '../modal/homeModal.dart';
import '../modal/bannerModal.dart';

class BlinkitHomeScreen extends StatefulWidget {
  const BlinkitHomeScreen({super.key});

  @override
  State<BlinkitHomeScreen> createState() => _BlinkitHomeScreenState();
}

class _BlinkitHomeScreenState extends State<BlinkitHomeScreen>
    with AutomaticKeepAliveClientMixin<BlinkitHomeScreen>, TickerProviderStateMixin {
  late final AnimationController _controller;

  final List<String> _searchHints = [
    'Search"  healthy diet"',
    'Search "  eyeshadow"',
    'Search"  ice-cream"',
    'Search "  milk"',
    'Search "  fresh vegetables"',
    'Search "  diwali lights"',
    'Search "  atta & dal"',
  ];

  @override
  bool get wantKeepAlive => true;

  Timer? _timer;
  Color _currentHeaderColor = const Color(0xFFED3237);
  String savedAddress = "";
  String userName = "Loading...";
  String savedAvatar = "";

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _initPrefs();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<SearchCubit>().startPlaceholderTimer(_searchHints);
        context.read<ProductCubit>().getProducts();
      }
    });
  }

  void saveSearchQuery(String query) async {
    List<String> history = prefs.getStringList('search_history') ?? [];
    if (!history.contains(query)) {
      history.insert(0, query);
      if (history.length > 5) history.removeLast();
      await prefs.setStringList('search_history', history);
    }
  }

  void saveAddressLocally(String address) async {
    await prefs.setString('last_address', address);
  }

  void _initPrefs() async {
    setState(() {
      savedAddress = prefs.getString('last_address') ?? "Loading address...";
      userName = prefs.getString('userName') ?? "Sujal Dave";
      savedAvatar = prefs.getString('user_avatar') ?? "";
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    const redColor = Color(0xFFED3237);
    final double screenWidth = MediaQuery.of(context).size.width;

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        bool isDarkMode = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system && MediaQuery.of(context).platformBrightness == Brightness.dark);

        Color scaffoldBg = isDarkMode ? const Color(0xFF121212) : Colors.white;
        Color textColor = isDarkMode ? Colors.white : Colors.black;

        return Scaffold(
          backgroundColor: scaffoldBg,
          body: BlocBuilder<HeaderCubit, HeaderState>(
            builder: (context, headerState) {
              if (headerState is HeaderLoading) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Lottie.asset(
                          'assets/cart_packing.json',
                          height: 100,
                          width: 100,
                          controller: _controller,
                          onLoaded: (composition) {
                            _controller
                              ..duration = composition.duration
                              ..forward();
                            _controller.repeat();
                          },
                          repeat: true,
                          frameRate: FrameRate.composition
                        ),
                        const SizedBox(height: 24),
                        Text(
                          "Everything you need, delivered to your doorstep",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDarkMode ? Colors.grey[300] : const Color(0xFF424242),
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const SizedBox(
                          width: 60,
                          child: LinearProgressIndicator(
                            color: Color(0xFFED3237),
                            backgroundColor: Color(0xFFF4F6F8),
                            minHeight: 3,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else if (headerState is HeaderLoaded) {
                saveAddressLocally(headerState.data.fullAddress);
                prefs.setString('user_avatar', headerState.data.avatar);

                return BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, searchState) {
                    return _buildMainUI(
                      context,
                      screenWidth,
                      headerState.data.deliveryTime,
                      headerState.data.avatar,
                      headerState.data.fullAddress.isNotEmpty ? headerState.data.fullAddress : savedAddress,
                      searchState,
                      isDarkMode,
                      scaffoldBg,
                      textColor,
                    );
                  },
                );
              } else if (headerState is HeaderAddressUpdated) {
                saveAddressLocally(headerState.address);

                return BlocBuilder<SearchCubit, SearchState>(
                  builder: (context, searchState) {
                    return _buildMainUI(
                      context,
                      screenWidth,
                      "10-15 MINS",
                      savedAvatar,
                      headerState.address,
                      searchState,
                      isDarkMode,
                      scaffoldBg,
                      textColor,
                    );
                  },
                );
              } else if (headerState is HeaderError) {
                return Center(child: Text("Error: ${headerState.message}", style: TextStyle(color: textColor)));
              }
              return const SizedBox();
            },
          ),
        );
      },
    );
  }

  Widget _buildMainUI(
      BuildContext context,
      double screenWidth,
      String deliveryTime,
      String avatarUrl,
      String currentAddress,
      SearchState searchState,
      bool isDarkMode,
      Color scaffoldBg,
      Color textColor) {
    const redColor = Color(0xFFED3237);

    Color dynamicHeaderColor = isDarkMode ? const Color(0xFF1C1315) : _currentHeaderColor;
    Color dynamicSaleColor = isDarkMode ? const Color(0xFF25161A) : _currentHeaderColor;
    Color searchFieldBg = isDarkMode ? const Color(0xFF2C2C2C) : Colors.white;

    return SingleChildScrollView(
      child: Column(
        children: [
          AnimatedContainer(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            duration: const Duration(milliseconds: 400),
            decoration: BoxDecoration(
              color: dynamicHeaderColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SafeArea(bottom: false, child: SizedBox.shrink()),
                InkWell(
                  onTap: () {
                    ShowBottomSheetButton.show(context);
                  },
                  child: Text(
                    "Blinkit",
                    style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      deliveryTime,
                      style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 20),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const BlinkitAccountScreen())),
                      child: CircleAvatar(
                        radius: 17,
                        backgroundColor: isDarkMode ? Colors.grey[800] : Colors.black,
                        backgroundImage: (avatarUrl.isNotEmpty)
                            ? NetworkImage(avatarUrl)
                            : (savedAvatar.isNotEmpty ? NetworkImage(savedAvatar) : null),
                        child: (avatarUrl.isEmpty && savedAvatar.isEmpty)
                            ? const Icon(Icons.person, color: Colors.white)
                            : null,
                      ),
                    )
                  ],
                ),
                InkWell(
                  onTap: () {
                    ShowBottomSheetButton.show(context);
                  },
                  child: Row(
                    children: [
                      Text(
                        "HOME -",
                        style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
                      ),
                      Expanded(
                        child: Text(
                          " $currentAddress",
                          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w400, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        child: const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 46,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: searchFieldBg,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 12),
                      Icon(Icons.search, color: isDarkMode ? Colors.white60 : Colors.black54, size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: BlocBuilder<SearchCubit, SearchState>(
                          builder: (context, state) {
                            return TextField(
                              onChanged: (value) {
                                context.read<SearchCubit>().performSearch(value);
                              },
                              style: TextStyle(color: textColor, fontSize: 15),
                              decoration: InputDecoration(
                                hintText: state.currentPlaceholder ?? "Search anything...",
                                hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[500], fontSize: 15),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              cursorColor: redColor,
                            );
                          },
                        ),
                      ),
                      if (context.watch<SearchCubit>().state.isSearching)
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                color: redColor,
                                strokeWidth: 2,
                              ),
                            ],
                          ),
                        )
                      else
                        SizedBox(
                          height: 30,
                          child: VerticalDivider(
                            width: 20,
                            thickness: 1,
                            color: isDarkMode ? Colors.white30 : Colors.black,
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: GestureDetector(
                          onTap: (){
                            BlinkitMicOverlay.show(context);
                          },
                            child: Icon(Icons.mic_none, color: isDarkMode ? Colors.white60 : Colors.black54)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Divider(color: Colors.white24, thickness: 1),
              ],
            ),
          ),
          Container(
            height: 200,
            color: dynamicSaleColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset('assets/images/creaks2.png', width: 43, height: 47.8),
                          const SizedBox(width: 2),
                          Image.asset('assets/images/creaks1.png', width: 41, height: 38.51),
                        ],
                      ),
                      Text(
                        "Mega Diwali Sale",
                        style: GoogleFonts.ptSerif(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: -0.3),
                      ),
                      Row(
                        children: [
                          Image.asset('assets/images/creaks1.png', width: 43, height: 45.8),
                          const SizedBox(width: 2),
                          Image.asset('assets/images/creaks2.png', width: 41, height: 38.51),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                BlocBuilder<CategoryCubit, CategoryState>(
                  builder: (context, state) {
                    if (state.status == CategoryStatus.loading) {
                      return const SizedBox(
                        height: 120,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    }
                    if (state.status == CategoryStatus.failure) {
                      return SizedBox(
                        height: 120,
                        child: Center(
                          child: Text(
                            "Failed to load categories\n${state.message ?? ''}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      );
                    }

                    return SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: state.categories.length,
                        itemBuilder: (context, index) {
                          final cat = state.categories[index];
                          return _buildCategoryCard(
                            title: cat.title,
                            imageUrl: cat.imageUrl,
                            screenWidth: MediaQuery.of(context).size.width,
                            isDarkMode: isDarkMode,
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          _buildProductSection(screenWidth, isDarkMode, textColor),
          _buildGrocerySection(screenWidth, isDarkMode, textColor),
        ],
      ),
    );
  }

  Widget _buildCategoryCard({required String title, required String imageUrl, required double screenWidth, required bool isDarkMode}) {
    return Container(
      width: 86,
      height: 108,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0XFF3A2A2A) : const Color(0XFFEAD3D3),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black, letterSpacing: -0.3),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Expanded(
            child: Image.network(
              imageUrl,
              width: 66,
              height: 66,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductSection(double screenWidth, bool isDarkMode, Color textColor) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const SizedBox(
            height: 300,
            child: Center(child: CircularProgressIndicator(color: Colors.red)),
          );
        }

        if (state is ProductError) {
          return SizedBox(
            height: 300,
            child: Center(child: Text("Error: ${state.message}", style: TextStyle(color: textColor))),
          );
        }

        if (state is ProductLoaded && state.products.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 230,
                child: ListView.builder(
                  key: const PageStorageKey('home_products'),
                  addAutomaticKeepAlives: true,
                  cacheExtent: 500,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.products.length,
                  itemBuilder: (context, index) {
                    final product = state.products[index];
                    return _buildProductCard(
                      item: product,
                      imageUrl: product.image,
                      title: product.name,
                      price: product.price,
                      timeMins: product.deliveryTimeMins,
                      canAdd: product.inStock,
                      screenWidth: screenWidth,
                      isNetworkImage: true,
                      isDarkMode: isDarkMode,
                      textColor: textColor,
                    );
                  },
                ),
              ),
            ],
          );
        }

        return const SizedBox(height: 300);
      },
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
    required bool isDarkMode,
    required Color textColor,
    bool isNetworkImage = false,
  }) {
    return Container(
      width: screenWidth * 0.28,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white, boxShadow: const []),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                  bottom: Radius.circular(12),
                ),
                child: SizedBox(
                  height: 120,
                  width: double.infinity,
                  child: isNetworkImage
                      ? Image.network(imageUrl, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.broken_image))
                      : Image.asset(imageUrl, fit: BoxFit.cover),
                ),
              ),
              if (canAdd)
                Positioned(
                  bottom: -10,
                  right: 1,
                  child: GestureDetector(
                    onTap: () {
                      context.read<ProductCubit>().addToCart(item);
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$title added!"),
                          backgroundColor: Colors.green,
                          duration: const Duration(seconds: 1),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDarkMode ? const Color(0xFF2C2C2C) : Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.green, width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Text(
                        "ADD",
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: const Color(0XFF27AF34),
                        ),
                      ),
                    ),
                  ),
                )
            ],
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Image.asset("assets/images/timer.png", width: 15, height: 15, color: isDarkMode ? Colors.grey[400] : null),
                const SizedBox(width: 4),
                Text(
                  "$timeMins MINS",
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: const Color(0XFF9C9C9C),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Text("₹ $price", style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.bold, color: textColor)),
          ),
        ],
      ),
    );
  }

  Widget _buildGrocerySection(double screenWidth, bool isDarkMode, Color textColor) {
    return BlocBuilder<GroceryCubit, GroceryState>(
      builder: (context, state) {
        if (state is GroceryLoading) {
          return SizedBox(
            height: 150,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircularProgressIndicator(
                    color: isDarkMode ? Colors.white : Colors.red,
                    strokeWidth: 2,
                  ),
                ],
              ),
            ),
          );
        }
        if (state is GroceryError) {
          return SizedBox(height: 150, child: Center(child: Text("Error: ${state.message}", style: TextStyle(color: textColor))));
        }
        if (state is GroceryLoaded) {
          if (state.categories.isEmpty) {
            return SizedBox(
              height: 50,
              child: Center(child: Text("No Grocery Categories Available", style: TextStyle(color: textColor))),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text("Grocery & Kitchen", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
              ),
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.categories.length,
                  itemBuilder: (context, index) {
                    final grocery = state.categories[index];
                    return _buildSmallCat(grocery.title, grocery.image, screenWidth, isDarkMode, textColor);
                  },
                ),
              ),
            ],
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildSmallCat(String title, String imageUrl, double screenWidth, bool isDarkMode, Color textColor) {
    final double widgetWidth = screenWidth * 0.18;
    Color smallCatBg = isDarkMode ? const Color(0XFF2A3636) : const Color(0XFFD9EBEB);

    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: SizedBox(
        width: widgetWidth,
        child: Column(
          children: [
            Container(
              width: 74,
              height: 81,
              decoration: BoxDecoration(
                color: smallCatBg,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: Image.network(
                imageUrl,
                width: 60,
                height: 84.84,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.category, size: 20, color: textColor.withOpacity(0.5)),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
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
                },
              ),
            ),
            const SizedBox(height: 9),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: textColor,
                letterSpacing: -0.3,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}