import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_pemmob/models/room_booking.dart';

void main() {
  group('Reservation Summary Unit Test', () {
    test('calculate booked rooms count correctly after booking and cancellation', () {
      List<RoomBooking> rooms = [
        RoomBooking(id: 1, roomName: 'Room 1', notes: 'Note 1', isBooked: false),
        RoomBooking(id: 2, roomName: 'Room 2', notes: 'Note 2', isBooked: false),
        RoomBooking(id: 3, roomName: 'Room 3', notes: 'Note 3', isBooked: false),
      ];

      // Initial booked count should be 0
      int bookedCount = rooms.where((r) => r.isBooked).length;
      expect(bookedCount, 0);

      // Book room 1
      rooms[0].isBooked = true;
      rooms[0].bookerName = 'Andi';
      bookedCount = rooms.where((r) => r.isBooked).length;
      expect(bookedCount, 1);

      // Book room 2
      rooms[1].isBooked = true;
      rooms[1].bookerName = 'Budi';
      bookedCount = rooms.where((r) => r.isBooked).length;
      expect(bookedCount, 2);

      // Cancel booking room 1
      rooms[0].isBooked = false;
      rooms[0].bookerName = '';
      bookedCount = rooms.where((r) => r.isBooked).length;
      expect(bookedCount, 1);
    });
  });
}
