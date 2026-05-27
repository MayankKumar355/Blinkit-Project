import 'package:equatable/equatable.dart';

class PromotionBanner {
  final String imageUrl; // Hum variable ka naam imageUrl hi rakhenge
  final String? title;
  final String? link;
  final String? buttonText;

  PromotionBanner({
    required this.imageUrl,
    this.title,
    this.link,
    this.buttonText,
  });

  factory PromotionBanner.fromJson(Map<String, dynamic> json) {
    return PromotionBanner(
      // FIX: API se 'image' key aa rahi hai, isliye json['image'] use karein
      imageUrl: json['image'] as String? ?? '',
      title: json['title'] as String?,
      link: json['link'] as String?,
      buttonText: json['buttonText'] as String?,
    );
  }
}

class BannerResponse with EquatableMixin {
  final bool success;
  final List<PromotionBanner> data;
  final String message;

  BannerResponse({
    required this.success,
    required this.data,
    required this.message,
  });

  factory BannerResponse.fromJson(Map<String, dynamic> json) {
    // API data agar null ho toh empty list bhejni hai
    var list = json['data'] as List? ?? [];

    List<PromotionBanner> bannerList = list
        .map((item) => PromotionBanner.fromJson(item as Map<String, dynamic>))
        .toList();

    return BannerResponse(
      success: json['success'] as bool? ?? false,
      data: bannerList,
      message: json['message'] as String? ?? '',
    );
  }
  bool get hasActiveBanners => data.isNotEmpty;
  @override
  List<Object?> get props => [success, data, message];
}