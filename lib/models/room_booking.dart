class RoomBooking {
  final int id;
  final String roomName;
  String bookerName;
  final String notes;
  bool isBooked;
  double latitude;
  double longitude;

  RoomBooking({
    required this.id,
    required this.roomName,
    this.bookerName = '',
    required this.notes,
    this.isBooked = false,
    this.latitude = -6.1754,
    this.longitude = 106.8272,
  });

  factory RoomBooking.fromJson(Map<String, dynamic> json) {
    return RoomBooking(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 1,
      roomName: json['roomName'] ?? json['title'] ?? 'Ruang Diskusi',
      bookerName: json['bookerName'] ?? '',
      notes: json['notes'] ?? json['body'] ?? '',
      isBooked: json['isBooked'] ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? -6.1754,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 106.8272,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'roomName': roomName,
      'bookerName': bookerName,
      'notes': notes,
      'isBooked': isBooked,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  RoomBooking copyWith({
    String? bookerName,
    bool? isBooked,
    double? latitude,
    double? longitude,
  }) {
    return RoomBooking(
      id: id,
      roomName: roomName,
      bookerName: bookerName ?? this.bookerName,
      notes: notes,
      isBooked: isBooked ?? this.isBooked,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
