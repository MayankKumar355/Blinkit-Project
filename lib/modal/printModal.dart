class PrintResponseModel {
  final bool success;
  final String message;
  final PrintData? data;

  PrintResponseModel({required this.success, required this.message, this.data});

  factory PrintResponseModel.fromJson(Map<String, dynamic> json) {
    return PrintResponseModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? PrintData.fromJson(json['data']) : null,
    );
  }
}

class PrintData {
  final int totalPages;
  final int totalPrice;
  final String fileName;

  PrintData({required this.totalPages, required this.totalPrice, required this.fileName});

  factory PrintData.fromJson(Map<String, dynamic> json) {
    return PrintData(
      totalPages: json['totalPages'],
      totalPrice: json['totalPrice'],
      fileName: json['fileName'],
    );
  }
}