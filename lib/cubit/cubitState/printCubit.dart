import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart'; // Zaroori import
import '../../repository/printRepository.dart';
import '../authState/printState.dart';

class PrintCubit extends Cubit<PrintState> {
  final PrintRepository repository;

  PrintCubit(this.repository) : super(PrintInitial());

  // String filePath ki jagah ab hum PlatformFile accept karenge
  Future<void> uploadFile(PlatformFile file) async {
    emit(PrintLoading());
    try {
      // Ab repository ko poora file object bhej rahe hain
      final response = await repository.uploadDocument(file);
      emit(PrintSuccess(response));
    } catch (e) {
      emit(PrintError(e.toString()));
    }
  }
}