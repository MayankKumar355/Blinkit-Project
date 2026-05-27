// import 'dart:convert';
// import 'package:dowld/constrant/constrant.dart';
// import 'package:http/http.dart' as http;
//
// import '../modal/bannerModal.dart';
//
// class PromotionRepository {
//   final String baseUrlPromotion;
//   final http.Client client;
//
//   PromotionRepository({
//     this.baseUrlPromotion = AppConfig.baseUrl,
//     http.Client? client,
//   }) : client = client ?? http.Client();
//
//   Future<BannerResponse> getActiveBanners() async {
//     final uri = Uri.parse(AppConfig.promotionEndpoint);
//     try {
//       final response = await client.get(
//         uri,
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//         },
//       );
//       if (response.statusCode == 200) {
//         final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
//         return BannerResponse.fromJson(jsonBody);
//       } else {
//         throw Exception(
//           'Failed to load banners - ${response.statusCode}\n${response.body}',
//         );
//       }
//     } catch (e) {
//       throw Exception('Error fetching banners: $e');
//     }
//   }
//
//   void dispose() {
//     client.close();
//   }
// }