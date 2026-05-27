// import 'package:dowld/cubit/authState/bannerState.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../repository/bannerRepositry.dart';
//
//
// class BannerCubit extends Cubit<BannerState> {
//   final PromotionRepository _repository;
//
//   BannerCubit({required PromotionRepository repository})
//       : _repository = repository,
//         super(BannerState.initial());
//
//   Future<void> fetchActiveBanners() async {
//     if (state.status == BannerStatus.loading) return;
//
//     emit(state.copyWith(status: BannerStatus.loading));
//
//     try {
//       final response = await _repository.getActiveBanners();
//
//       if (response.hasActiveBanners) {
//         emit(state.copyWith(
//           status: BannerStatus.success,
//           banners: response,
//           message: null,
//         ));
//       } else {
//         emit(state.copyWith(
//           status: BannerStatus.empty,
//           banners: response,
//           message: response.message,
//         ));
//       }
//     } catch (e) {
//       emit(state.copyWith(
//         status: BannerStatus.failure,
//         message: e.toString(),
//       ));
//     }
//   }
//
//   @override
//   Future<void> close() {
//     _repository.dispose();
//     return super.close();
//   }
// }