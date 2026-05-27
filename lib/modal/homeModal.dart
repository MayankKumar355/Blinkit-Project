import 'dart:convert';
import 'package:flutter/material.dart';

class HeaderDataModel {
  final String name;
  final String avatar;
  final String addressLabel;
  final String fullAddress;
  final String deliveryTime;

  HeaderDataModel({
    required this.name,
    required this.avatar,
    required this.addressLabel,
    required this.fullAddress,
    required this.deliveryTime,
  });

  // Factory constructor JSON se object banane ke liye
  factory HeaderDataModel.fromApi(Map profile, Map location, Map estimate) {
    return HeaderDataModel(
      name: profile['name'] ?? '',
      avatar: profile['avatar'] ?? '',
      addressLabel: location['label'] ?? 'HOME',
      fullAddress: location['fullAddress'] ?? '',
      deliveryTime: estimate['message'] ?? "${estimate['minutes']} mins",
    );
  }
}
