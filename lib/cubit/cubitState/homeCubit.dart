import 'dart:convert';
import 'package:dowld/repository/categoryRepository.dart';
import 'package:dowld/repository/printRepository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../repository/bannerRepositry.dart';
import '../../repository/homeRepository.dart';
import '../../repository/searchRepositry.dart';
import '../authState/homeState.dart';

class HeaderCubit extends Cubit<HeaderState> {
  final HomeRepository homeRepository;
  final SearchRepository searchRepository;
  final CategoryRepository categoryRepository;
  final PrintRepository printRepository;

  HeaderCubit({
    required this.homeRepository,
    required this.searchRepository,
    required this.categoryRepository,
    required this.printRepository,
  }) : super(HeaderInitial());

  Future<void> loadHeader() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cachedData = prefs.getString('header_cache');

    emit(HeaderLoading());
    try {
      final headerData = await homeRepository.getHeaderData();
      await prefs.setString('header_cache', jsonEncode(headerData.toString()));

      emit(HeaderLoaded(headerData));
    } catch (e) {
      if (cachedData != null) {
        emit(HeaderError("Offline: Using cached data. Error: ${e.toString()}"));
      } else {
        emit(HeaderError(e.toString()));
      }
    }
  }

  Future<void> performSearch(String query) async {
    try {
      final results = await searchRepository.searchProducts(query);
    } catch (e) {
      emit(HeaderError("Search failed: ${e.toString()}"));
    }
  }

  Future<void> updateAddress(String newAddress) async {
    try {
      emit(HeaderLoading());

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_current_address', newAddress);
      emit(HeaderAddressUpdated(newAddress));
    } catch (e) {
      emit(HeaderError("Address update failed: ${e.toString()}"));
    }
  }
}