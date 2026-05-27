import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/cubitState/themeCubit.dart';
import '../features/blinkitCartScreen.dart';
import '../features/blinkitCategoryScreen.dart';
import '../features/blinkitHomeScreen.dart';
import '../features/blinkitPrintScreen.dart';

class MyBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final bool isDarkMode;

  const MyBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.isDarkMode,
  });

  Widget _buildCustomIcon(String assetPath, {required bool isSelected}) {
    return Image.asset(
      assetPath,
      width: 24,
      height: 24,
      color: isSelected
          ? (isDarkMode ? Colors.white : Colors.black)
          : Colors.grey.shade500,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> labels = ["Home", "Order Again", "Categories", "Print"];
    final List<String> icons = [
      'assets/images/home 1.png',
      'assets/images/shopping-bag 1.png',
      'assets/images/category 1.png',
      'assets/images/printer 1 (1).png',
    ];

    return Container(
      // 🛠️ FIX 1: Bottom bar ka background color dark mode ke hisab se change hoga
      color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(4, (index) {
            final bool isSelected = currentIndex == index;

            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 4,
                      width: isSelected ? 32 : 0,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (isDarkMode ? Colors.white : Colors.black87)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 6),
                    _buildCustomIcon(icons[index], isSelected: isSelected),
                    const SizedBox(height: 4),
                    Text(
                      labels[index],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected
                            ? (isDarkMode ? Colors.white : Colors.black87)
                            : Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class HomeScreenExample extends StatefulWidget {
  const HomeScreenExample({super.key});

  @override
  State<HomeScreenExample> createState() => _HomeScreenExampleState();
}

class _HomeScreenExampleState extends State<HomeScreenExample> {
  int _currentNavIndex = 0;

  final List<Widget> _pages = const [
    BlinkitHomeScreen(),
    BlinkitCartScreen(),
    BlinkitCategoryScreen(),
    BlinkitPrintStoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool isDark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system &&
                MediaQuery.of(context).platformBrightness == Brightness.dark);

        return Scaffold(
          backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
          body: IndexedStack(
            index: _currentNavIndex,
            children: _pages,
          ),
          bottomNavigationBar: MyBottomNavBar(
            currentIndex: _currentNavIndex,
            isDarkMode: isDark,
            onTap: (index) {
              setState(() {
                _currentNavIndex = index;
              });
            },
          ),
        );
      },
    );
  }
}
