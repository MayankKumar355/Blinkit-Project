// States

import '../../modal/printModal.dart';
abstract class PrintState {}
class PrintInitial extends PrintState {}
class PrintLoading extends PrintState {}
class PrintSuccess extends PrintState {
  final PrintResponseModel response;
  PrintSuccess(this.response);
}
class PrintError extends PrintState {
  final String message;
  PrintError(this.message);
}
