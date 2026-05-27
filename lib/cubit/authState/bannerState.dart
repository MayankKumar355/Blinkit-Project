import 'package:equatable/equatable.dart';
import '../../modal/bannerModal.dart';

enum BannerStatus { initial, loading, success, empty, failure }

class BannerState extends Equatable {
  final BannerStatus status;
  final BannerResponse? banners;
  final String? message;

  const BannerState({
    required this.status,
    this.banners,
    this.message,
  });

  factory BannerState.initial() {
    return const BannerState(status: BannerStatus.initial);
  }
  BannerState copyWith({
    BannerStatus? status,
    BannerResponse? banners,
    String? message,
  }) {
    return BannerState(
      status: status ?? this.status,
      banners: banners ?? this.banners,
      message: message ?? this.message,
    );
  }
  @override
  List<Object?> get props => [status, banners, message];
}