import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repository/aiAgentRepository.dart';
import '../authState/aiAgentState.dart';


class AiAgentCubit extends Cubit<AiAgentState> {
  final AiAgentRepository repository;

  AiAgentCubit(this.repository) : super(AiAgentInitial());

  Future<void> processVoiceInput(String voiceText) async {
    if (voiceText.trim().isEmpty) return;

    emit(AiAgentLoading());
    try {
      final response = await repository.sendMessageToAgent(voiceText);
      emit(AiAgentSuccess(response));
    } catch (e) {
      emit(AiAgentFailure(e.toString()));
    }
  }
}