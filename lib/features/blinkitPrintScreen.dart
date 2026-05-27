import 'package:dowld/cubit/authState/printState.dart';
import 'package:dowld/cubit/cubitState/themeCubit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../cubit/authState/homeState.dart';
import '../cubit/authState/searchState.dart';
import '../cubit/cubitState/homeCubit.dart';
import '../cubit/cubitState/printCubit.dart';
import '../cubit/cubitState/searchCubit.dart';
import 'blinkitCategoryScreen.dart';

const Color PRIMARY_COLOR = Color(0XFFF7CB45);

class BlinkitPrintStoreScreen extends StatelessWidget {
  const BlinkitPrintStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final screenHeight = size.height;
    final redColor = Colors.red;

    final double horizontalPadding = screenWidth * 0.04;
    final double cardHeight = screenHeight * 0.22;

    Future<void> _handleFileUpload(BuildContext context) async {
      try {
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf', 'jpg', 'png', 'docx'],
          allowMultiple: false,
          withData: true,
        );

        if (result != null) {
          final selectedFile = result.files.single;
          context.read<PrintCubit>().uploadFile(selectedFile);
        }
      } catch (e) {
        debugPrint("Error picking file: $e");
      }
    }

    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        final bool dark = themeMode == ThemeMode.dark ||
            (themeMode == ThemeMode.system &&
                MediaQuery.of(context).platformBrightness == Brightness.dark);

        return Scaffold(
          backgroundColor: dark ? const Color(0xFF0F0F0F) : Colors.pink.shade50,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<HeaderCubit, HeaderState>(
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
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 14),
                                  duration: const Duration(milliseconds: 400),
                                  decoration: BoxDecoration(
                                      color: dark
                                          ? const Color(0xFF1E1E1E)
                                          : const Color(0XFFF7CB45)),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const SafeArea(
                                          bottom: false,
                                          child: SizedBox.shrink()),
                                      Text("Blinkit",
                                          style: GoogleFonts.poppins(
                                              color:
                                              dark ? Colors.white : Colors.black,
                                              fontWeight: FontWeight.w700,fontSize: 12)),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(data.deliveryTime,
                                              style:GoogleFonts.poppins(
                                                  fontSize: 20,
                                                  color: dark
                                                      ? Colors.white
                                                      : Colors.black,
                                                  fontWeight: FontWeight.w700)
                                          ),
                                          CircleAvatar(
                                            radius: 17,
                                            backgroundColor: dark
                                                ? Colors.white24
                                                : Colors.black,
                                            backgroundImage:
                                                data.avatar.isNotEmpty
                                                    ? NetworkImage(data.avatar)
                                                    : null,
                                            child: data.avatar.isEmpty
                                                ? Icon(Icons.person,
                                                    color: dark
                                                        ? Colors.white
                                                        : Colors.black,
                                                    size: 17)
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
                                                  overflow:
                                                      TextOverflow.ellipsis)),
                                          Expanded(
                                            child: Icon(Icons.keyboard_arrow_down,
                                                color: dark
                                                    ? Colors.white
                                                    : Colors.black),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      _buildSearchBar(
                                          context, searchState, redColor, dark),
                                    ],
                                  ),
                                ),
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
                const SizedBox(height: 20),
                BlocListener<PrintCubit, PrintState>(
                  listener: (context, state) {
                    if (state is PrintSuccess) {
                      _showSuccessBottomSheet(context, state, dark);
                    } else if (state is PrintError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(state.message),
                            backgroundColor: Colors.red),
                      );
                    }
                  },
                  child: Center(
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: horizontalPadding),
                      child: Text(
                        "Print Store",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                          fontSize: screenWidth > 400 ? 32 : 28,
                          color: dark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Text(
                      "Blinkit ensures secure prints at every stage",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: const Color(0XFF9C9C9C),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding, vertical: 8.0),
                  child: Container(
                    height: cardHeight < 163 ? 163 : cardHeight,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: dark ? const Color(0xFF1E1E1E) : Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: dark
                          ? Border.all(color: Colors.grey.shade800, width: 0.5)
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(dark ? 0.3 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Documents",
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    color: dark ? Colors.white : Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildFeatureRow(
                                    "Price starting at rs 3/page", screenWidth),
                                const SizedBox(height: 5),
                                _buildFeatureRow(
                                    "Paper quality: 70 GSM", screenWidth),
                                const SizedBox(height: 5),
                                _buildFeatureRow(
                                    "Single side prints", screenWidth),
                                const Spacer(),
                                ElevatedButton(
                                  onPressed: () {
                                    _handleFileUpload(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    minimumSize: Size(screenWidth * 0.35, 40),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    backgroundColor: const Color(0XFF27AF34),
                                  ),
                                  child: Text(
                                    "Upload Files",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily:
                                          GoogleFonts.poppins().fontFamily,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                return Image.asset(
                                  "assets/images/print.png",
                                  height: constraints.maxHeight * 0.8,
                                  width: constraints.maxWidth * 0.8,
                                  fit: BoxFit.contain,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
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

  Widget _buildFeatureRow(String text, double screenWidth) {
    return Row(
      children: [
        const Icon(
          Icons.star,
          size: 12,
          color: Color(0XFF9C9C9C),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: screenWidth < 360 ? 18 : 11,
              color: const Color(0XFF9C9C9C),
            ),
          ),
        )
      ],
    );
  }

  void _showSuccessBottomSheet(
      BuildContext context, PrintSuccess state, bool dark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: dark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 50),
            const SizedBox(height: 10),
            Text(
              "Document Ready",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: dark ? Colors.white : Colors.black),
            ),
            Divider(color: dark ? Colors.grey.shade800 : Colors.grey.shade300),
            ListTile(
              title: Text("Total Pages",
                  style:
                      TextStyle(color: dark ? Colors.white70 : Colors.black)),
              trailing: Text("${state.response.data?.totalPages}",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: dark ? Colors.white : Colors.black)),
            ),
            ListTile(
              title: Text("Total Amount",
                  style:
                      TextStyle(color: dark ? Colors.white70 : Colors.black)),
              trailing: Text("₹${state.response.data?.totalPrice}",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.green)),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    backgroundColor: dark ? Colors.white : Colors.black),
                child: Text("Pay & Print",
                    style: TextStyle(
                        color: dark ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
