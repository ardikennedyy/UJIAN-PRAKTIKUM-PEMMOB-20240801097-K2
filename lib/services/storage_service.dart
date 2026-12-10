import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/room_booking.dart';
import 'api_service.dart';

class StorageService {
  static Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/room_bookings.json');
  }

  static Future<List<RoomBooking>> loadBookings() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        List<dynamic> jsonList = json.decode(contents);
        List<RoomBooking> bookings = jsonList.map((e) => RoomBooking.fromJson(e)).toList();
        if (bookings.isNotEmpty) {
          return bookings;
        }
      }
    } catch (e) {
      // Ignore read errors
    }

    // If empty or file doesn't exist, fetch from API
    List<RoomBooking> apiRooms = await ApiService.fetchRooms();
    await saveBookings(apiRooms);
    return apiRooms;
  }

  static Future<void> saveBookings(List<RoomBooking> bookings) async {
    try {
      final file = await _localFile;
      String jsonString = json.encode(bookings.map((e) => e.toJson()).toList());
      await file.writeAsString(jsonString);
    } catch (e) {
      // Ignore write errors
    }
  }
}
