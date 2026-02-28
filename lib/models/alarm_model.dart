class AlarmModel {
  final int id;
  final DateTime time;
  final bool isEnabled;
  final String label;

  AlarmModel({
    required this.id,
    required this.time,
    this.isEnabled = true,
    this.label = 'Alarm',
  });

  AlarmModel copyWith({
    int? id,
    DateTime? time,
    bool? isEnabled,
    String? label,
  }) {
    return AlarmModel(
      id: id ?? this.id,
      time: time ?? this.time,
      isEnabled: isEnabled ?? this.isEnabled,
      label: label ?? this.label,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'time': time.toIso8601String(),
      'isEnabled': isEnabled,
      'label': label,
    };
  }

  factory AlarmModel.fromJson(Map<String, dynamic> json) {
    return AlarmModel(
      id: json['id'],
      time: DateTime.parse(json['time']),
      isEnabled: json['isEnabled'],
      label: json['label'],
    );
  }
}
