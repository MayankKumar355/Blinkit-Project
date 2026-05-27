class AiAgentModel {
  final bool success;
  final String aiResponse;
  final String action;
  final String keyword;

  AiAgentModel({
    required this.success,
    required this.aiResponse,
    required this.action,
    required this.keyword,
  });

  factory AiAgentModel.fromJson(Map<String, dynamic> json) {
    return AiAgentModel(
      success: json['success'] ?? false,
      aiResponse: json['aiResponse'] ?? '',
      action: json['action'] ?? 'NORMAL_CHAT',
      keyword: json['keyword'] ?? '',
    );
  }
}