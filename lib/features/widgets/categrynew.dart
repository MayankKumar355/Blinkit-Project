// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// // Aapke Cubits aur States
// import '../cubit/authState/homeState.dart';
// import '../cubit/authState/searchState.dart';
// import '../cubit/cubitState/homeCubit.dart';
// import '../cubit/cubitState/searchCubit.dart';
// import '../cubit/cubitState/groceryCubit.dart'; // Isse ensure karein
// import '../cubit/authState/groceryState.dart'; // Isse ensure karein
//
// const Color PRIMARY_YELLOW = Color(0XFFF7CB45);
//
// class BlinkitCategoryScreen extends StatelessWidget {
//   const BlinkitCategoryScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: BlocBuilder<HeaderCubit, HeaderState>(
//         builder: (context, headerState) {
//           if (headerState is HeaderLoading) {
//             return const Center(child: CircularProgressIndicator(color: PRIMARY_YELLOW));
//           }
//
//           if (headerState is HeaderLoaded) {
//             final data = headerState.data;
//
//             return BlocBuilder<SearchCubit, SearchState>(
//               builder: (context, searchState) {
//                 return Column(
//                   children: [
//                     // --- 1. Top Header Section ---
//                     _buildHeader(context, data, searchState, screenWidth),
//
//                     // --- 2. Scrollable Body Content ---
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const SizedBox(height: 20),
//                             const Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 16),
//                               child: Text(
//                                 "Grocery & Kitchen",
//                                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                               ),
//                             ),
//
//                             // --- API Category Grid ---
//                             _buildGroceryGrid(screenWidth),
//
//                             const SizedBox(height: 20),
//                             // Aap yahan doosre sections (Snacks etc.) bhi add kar sakte hain
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 );
//               },
//             );
//           }
//           return const Center(child: Text("Error loading header data"));
//         },
//       ),
//     );
//   }
//
//   // Header Widget
//   Widget _buildHeader(BuildContext context, dynamic data, SearchState searchState, double screenWidth) {
//     return AnimatedContainer(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       duration: const Duration(milliseconds: 400),
//       decoration: const BoxDecoration(color: PRIMARY_YELLOW),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const SafeArea(bottom: false, child: SizedBox.shrink()),
//           const Text("Blinkit", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(data.deliveryTime, style: const TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold)),
//               CircleAvatar(
//                 radius: screenWidth * 0.04,
//                 backgroundColor: Colors.black,
//                 backgroundImage: data.avatar.isNotEmpty ? NetworkImage(data.avatar) : null,
//                 child: data.avatar.isEmpty ? const Icon(Icons.person, color: Colors.white, size: 22) : null,
//               )
//             ],
//           ),
//           Row(
//             children: [
//               Text("${data.addressLabel} - ", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
//               Expanded(child: Text(data.fullAddress, style: const TextStyle(color: Colors.black), overflow: TextOverflow.ellipsis)),
//               const Icon(Icons.keyboard_arrow_down, color: Colors.black),
//             ],
//           ),
//           const SizedBox(height: 12),
//           _buildSearchBar(context, searchState),
//         ],
//       ),
//     );
//   }
//
//   // API Grid Logic
//   Widget _buildGroceryGrid(double screenWidth) {
//     return BlocBuilder<GroceryCubit, GroceryState>(
//       builder: (context, state) {
//         if (state is GroceryLoading) {
//           return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
//         }
//         if (state is GroceryLoaded) {
//           return GridView.builder(
//             padding: const EdgeInsets.all(16),
//             shrinkWrap: true, // ScrollView ke andar use karne ke liye
//             physics: const NeverScrollableScrollPhysics(), // SingleChildScrollView ko handle karne ke liye
//             itemCount: state.categories.length,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 4, // Ek line mein 4 items
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 20,
//               childAspectRatio: 0.7, // Item ki height-width ratio
//             ),
//             itemBuilder: (context, index) {
//               final grocery = state.categories[index];
//               return _buildSmallCat(grocery.title, grocery.image, screenWidth);
//             },
//           );
//         }
//         return const SizedBox(height: 100, child: Center(child: Text("No Data")));
//       },
//     );
//   }
//
//   // Aapka banaya hua Small Category Widget
//   Widget _buildSmallCat(String title, String imageUrl, double screenWidth) {
//     return Column(
//       children: [
//         Container(
//           width: 71,
//           height: 78,
//           decoration: BoxDecoration(
//             color: const Color(0XFFD9EBEB),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           padding: const EdgeInsets.all(12),
//           child: Image.network(
//             imageUrl,
//             fit: BoxFit.contain,
//             errorBuilder: (context, error, stackTrace) => const Icon(Icons.category, size: 20),
//           ),
//         ),
//         const SizedBox(height: 6),
//         Text(
//           title,
//           style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w400, color: Colors.black),
//           textAlign: TextAlign.center,
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//         ),
//       ],
//     );
//   }
//
//   // Search Bar Widget
//   Widget _buildSearchBar(BuildContext context, SearchState state) {
//     return Container(
//       height: 46,
//       decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
//       child: Row(
//         children: [
//           const SizedBox(width: 12),
//           const Icon(Icons.search, color: Colors.black54),
//           const SizedBox(width: 8),
//           Expanded(
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: state.currentPlaceholder ?? "Search anything...",
//                 border: InputBorder.none,
//                 hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
//               ),
//             ),
//           ),
//           const SizedBox(height: 30, child: VerticalDivider(width: 20, thickness: 1, color: Colors.black26)),
//           const Icon(Icons.mic_none, color: Colors.black54),
//           const SizedBox(width: 12),
//         ],
//       ),
//     );
//   }
// }