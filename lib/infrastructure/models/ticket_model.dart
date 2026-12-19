class TicketModel {
  const TicketModel({required this.id, required this.code});

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(id: json['id'] as String, code: json['code'] as String);
  }

  final String id;

  final String code;
}
