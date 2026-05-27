class UserModel {
  final String? id;
  final String fullName;
  final String phoneNumber;
  final bool isZomatoUser;
  final List<AddressModel> savedAddresses;

  UserModel({
    this.id,
    required this.fullName,
    required this.phoneNumber,
    this.isZomatoUser = false,
    this.savedAddresses = const [],
  });

  // JSON से Dart ऑब्जेक्ट बनाने के लिए
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      fullName: json['fullName'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      isZomatoUser: json['isZomatoUser'] ?? false,
      savedAddresses: (json['savedAddresses'] as List?)
          ?.map((e) => AddressModel.fromJson(e))
          .toList() ??
          [],
    );
  }

  // Dart ऑब्जेक्ट को JSON में बदलने के लिए (POST request के लिए)
  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'isZomatoUser': isZomatoUser,
      'savedAddresses': savedAddresses.map((e) => e.toJson()).toList(),
    };
  }
}

class AddressModel {
  final String? addressLine;
  final String? city;
  final String? state;
  final String? pincode;

  AddressModel({this.addressLine, this.city, this.state, this.pincode});

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      addressLine: json['addressLine'],
      city: json['city'],
      state: json['state'],
      pincode: json['pincode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'addressLine': addressLine,
      'city': city,
      'state': state,
      'pincode': pincode,
    };
  }
}