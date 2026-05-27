
import '../../modal/aiAgentModal.dart';

abstract class AiAgentState {}

class AiAgentInitial extends AiAgentState {}

class AiAgentLoading extends AiAgentState {}

class AiAgentSuccess extends AiAgentState {
  final AiAgentModel responseData;
  AiAgentSuccess(this.responseData);
}

class AiAgentFailure extends AiAgentState {
  final String error;
  AiAgentFailure(this.error);
}