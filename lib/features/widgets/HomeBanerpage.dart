//Banner Part

//banner part
// if (banners == null)
//   const SizedBox(
//     height: 160,
//     child: Center(
//         child: CircularProgressIndicator(color: Colors.white)),
//   )
// else if (banners.data.isEmpty)
//   Padding(
//     padding: const EdgeInsets.symmetric(
//         horizontal: 16, vertical: 12),
//     child: Text(
//       banners.message,
//       style: const TextStyle(color: Colors.white70, fontSize: 14),
//     ),
//   )
// else
//   AspectRatio(
//     aspectRatio: 16 / 6,
//      child: PageView.builder(
//       itemCount: banners.data.length,
//        onPageChanged: (index) {
//          setState(() {
//            if (index % 3 == 0) {
//              _currentHeaderColor = const Color(0xFFED3237); // Red
//            } else if (index % 3 == 0){
//              _currentHeaderColor = const Color(0xFF2D6A4F); // Green (for organic/veg)
//            }else {
//              _currentHeaderColor = const Color(0xFF3B3B3B); // Dark Grey/Black
//            }
//          });
//        },
//        itemBuilder: (context, index) {
//         final banner = banners.data[index];
//         return GestureDetector(
//           onTap: () {
//             if (banner.link?.isNotEmpty ?? false) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                     content:
//                     Text("Opening offer: ${banner.link}")),
//               );
//             }
//           },
//           child: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 12),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: const [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 10,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(16),
//               child: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Image.network(
//                     banner.imageUrl,
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) => Container(
//                       color: Colors.white,
//                       child: const Icon(
//                           Icons.image_not_supported,
//                           size: 50),
//                     ),
//                   ),
//                   if (banner.title?.isNotEmpty ?? false)
//                     Positioned(
//                       bottom: 16,
//                       left: 16,
//                       right: 16,
//                       child: Text(
//                         banner.title!,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           shadows: [
//                             Shadow(
//                                 blurRadius: 6,
//                                 color: Colors.black)
//                           ],
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     ),
//   ),
//
