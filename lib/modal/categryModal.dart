import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  final String id;
  final String title;
  final String imageUrl;
  final String? slug;     // optional - for navigation

  const CategoryModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.slug,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      slug: json['slug'] as String?,
    );
  }

  @override
  List<Object?> get props => [id, title, imageUrl, slug];
}

class CategoryResponse {
  final bool success;
  final int count;
  final List<CategoryModel> data;

  CategoryResponse({
    required this.success,
    required this.count,
    required this.data,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      success: json['success'] as bool,
      count: json['count'] as int,
      data: (json['data'] as List<dynamic>)
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}