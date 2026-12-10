import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/room_booking.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';
  static const String nimTag = '005'; // NIM Ganjil 3 digit

  static const List<String> _campusNotes = [
    "Fasilitas: AC, WiFi Cepat, Proyektor LCD, Whiteboard Besar. Kapasitas 6-8 orang.",
    "Fasilitas: Smart TV LED 50 inch, Soket Listrik di setiap meja, AC. Kapasitas 10 orang.",
    "Fasilitas: 10 PC Workstation, Jaringan LAN kampus, Printer laser. Kapasitas 10 orang.",
    "Fasilitas: Ruang kedap suara, lampu belajar individual, suasana tenang untuk riset.",
    "Fasilitas: Sound system, Proyektor besar, AC sentral, podium diskusi. Kapasitas 25 orang."
  ];

  static Future<List<RoomBooking>> fetchRooms() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((jsonItem) {
          int id = jsonItem['id'] is int ? jsonItem['id'] : 1;
          String noteText = _campusNotes[(id - 1) % _campusNotes.length];
          return RoomBooking(
            id: id,
            roomName: "Ruang Diskusi #$id ($nimTag)",
            notes: noteText,
            bookerName: '',
            isBooked: false,
            latitude: -6.1754,
            longitude: 106.8272,
          );
        }).toList();
      } else {
        throw Exception('Failed to load rooms from API');
      }
    } catch (e) {
      // Fallback initial rooms if offline
      return [
        RoomBooking(id: 1, roomName: "Ruang Perpus A ($nimTag)", notes: _campusNotes[0], isBooked: false),
        RoomBooking(id: 2, roomName: "Ruang Diskusi B ($nimTag)", notes: _campusNotes[1], isBooked: false),
        RoomBooking(id: 3, roomName: "Lab Komputer C ($nimTag)", notes: _campusNotes[2], isBooked: false),
        RoomBooking(id: 4, roomName: "Ruang Baca D ($nimTag)", notes: _campusNotes[3], isBooked: false),
        RoomBooking(id: 5, roomName: "Auditorium Mini E ($nimTag)", notes: _campusNotes[4], isBooked: false),
      ];
    }
  }

  static Future<bool> postReservation(RoomBooking booking) async {
    try {
      final payload = {
        ...booking.toJson(),
        'userId': 5,
        'nim': nimTag,
      };
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: json.encode(payload),
      );
      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      return true; // Simulate success offline
    }
  }

  static Future<bool> deleteReservation(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$id'));
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      return true; // Simulate success offline
    }
  }
}
