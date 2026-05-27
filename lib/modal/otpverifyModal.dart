class OtpModal {
  final String? id;
  final String phoneNumber;
  final String? token;

  OtpModal({this.id, required this.phoneNumber, this.token});

  factory OtpModal.fromJson(Map<String, dynamic> json) {
    return OtpModal(
      id: json['data'] != null ? json['data']['_id'] : null,
      phoneNumber: json['data'] != null ? json['data']['phoneNumber'] : '',
      token: json['token'],
    );
  }
}