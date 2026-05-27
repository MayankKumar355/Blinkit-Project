class GroceryModal {
  final String id;
  final String title;
  final String image;
  final bool isActive;

  GroceryModal({
    required this.id,
    required this.title,
    required this.image,
    required this.isActive,
  });

  // Factory to create object from JSON
  factory GroceryModal.fromJson(Map<String, dynamic> json) {
    return GroceryModal(
      id: json['_id'] ?? '', // MongoDB uses _id
      title: json['title'] ?? '',
      image: json['image'] ?? '',
      isActive: json['isActive'] ?? false,
    );
  }
}