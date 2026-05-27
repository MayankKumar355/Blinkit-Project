import 'package:dowld/modal/bannerModal.dart';

import '../../modal/homeModal.dart';

abstract class HeaderState {}

class HeaderInitial extends HeaderState {}
class HeaderLoading extends HeaderState {}
class HeaderLoaded extends HeaderState {
  final HeaderDataModel data;
  final BannerResponse? banners;

  HeaderLoaded(this.data, {this.banners});}

class HeaderError extends HeaderState {
  final String message;
  HeaderError(this.message);
}
class HeaderAddressUpdated extends HeaderState {
  final String address;
  HeaderAddressUpdated(this.address);
}