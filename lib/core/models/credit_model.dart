class CreditModel {
  final String userId;
  final int credits;

  CreditModel({
    required this.userId,
    required this.credits,
  });

  factory CreditModel.fromJson(Map<String, dynamic> json) {
    return CreditModel(
      userId: json['user_id'],
      credits: json['credits'],
    );
  }
}