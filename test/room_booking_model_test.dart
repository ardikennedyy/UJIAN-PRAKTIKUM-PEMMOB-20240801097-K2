import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_pemmob/models/room_booking.dart';

void main() {
  group('RoomBooking Model Unit Test', () {
    test('fromJson creates valid RoomBooking object', () {
      final jsonMap = {
        'id': 1,
        'roomName': 'Ruang Perpus A',
        'bookerName': 'Budi',
        'notes': 'AC dan WiFi',
        'isBooked': true,
        'latitude': -6.1754,
        'longitude': 106.8272,
      };

      final room = RoomBooking.fromJson(jsonMap);

      expect(room.id, 1);
      expect(room.roomName, 'Ruang Perpus A');
      expect(room.bookerName, 'Budi');
      expect(room.notes, 'AC dan WiFi');
      expect(room.isBooked, true);
      expect(room.latitude, -6.1754);
      expect(room.longitude, 106.8272);
    });

    test('toJson converts RoomBooking object correctly', () {
      final room = RoomBooking(
        id: 2,
        roomName: 'Ruang Diskusi B',
        bookerName: 'Siti',
        notes: 'Whiteboard',
        isBooked: false,
        latitude: -6.2000,
        longitude: 106.8000,
      );

      final jsonMap = room.toJson();

      expect(jsonMap['id'], 2);
      expect(jsonMap['roomName'], 'Ruang Diskusi B');
      expect(jsonMap['bookerName'], 'Siti');
      expect(jsonMap['notes'], 'Whiteboard');
      expect(jsonMap['isBooked'], false);
      expect(jsonMap['latitude'], -6.2000);
      expect(jsonMap['longitude'], 106.8000);
    });
  });
}
