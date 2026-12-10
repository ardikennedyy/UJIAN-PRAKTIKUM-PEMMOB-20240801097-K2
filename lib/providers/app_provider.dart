import 'package:flutter/material.dart';
import '../models/room_booking.dart';
import '../services/storage_service.dart';
import '../services/api_service.dart';
import 'package:geolocator/geolocator.dart';

class AppProvider extends ChangeNotifier {
  List<RoomBooking> rooms = [];
  bool isLoading = false;
  ThemeMode themeMode = ThemeMode.light;
  Locale locale = const Locale('id', ''); // Default Indonesia for NIM Ganjil

  AppProvider() {
    loadData();
  }

  void toggleTheme(bool isDark) {
    themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    locale = newLocale;
    notifyListeners();
  }

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();
    rooms = await StorageService.loadBookings();
    isLoading = false;
    notifyListeners();
  }

  Future<void> bookRoom(int id, String bookerName, double lat, double lng) async {
    isLoading = true;
    notifyListeners();

    int index = rooms.indexWhere((r) => r.id == id);
    if (index != -1) {
      rooms[index].bookerName = bookerName;
      rooms[index].isBooked = true;
      rooms[index].latitude = lat;
      rooms[index].longitude = lng;

      await ApiService.postReservation(rooms[index]);
      await StorageService.saveBookings(rooms);
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> cancelBooking(int id) async {
    isLoading = true;
    notifyListeners();

    int index = rooms.indexWhere((r) => r.id == id);
    if (index != -1) {
      rooms[index].bookerName = '';
      rooms[index].isBooked = false;

      await ApiService.deleteReservation(id);
      await StorageService.saveBookings(rooms);
    }

    isLoading = false;
    notifyListeners();
  }

  int get bookedCount => rooms.where((r) => r.isBooked).length;

  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Position(
        latitude: -6.1754,
        longitude: 106.8272,
        timestamp: DateTime.now(),
        accuracy: 1.0,
        altitude: 0.0,
        heading: 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
        altitudeAccuracy: 0.0,
        headingAccuracy: 0.0,
      );
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Position(
          latitude: -6.1754,
          longitude: 106.8272,
          timestamp: DateTime.now(),
          accuracy: 1.0,
          altitude: 0.0,
          heading: 0.0,
          speed: 0.0,
          speedAccuracy: 0.0,
          altitudeAccuracy: 0.0,
          headingAccuracy: 0.0,
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Position(
        latitude: -6.1754,
        longitude: 106.8272,
        timestamp: DateTime.now(),
        accuracy: 1.0,
        altitude: 0.0,
        heading: 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
        altitudeAccuracy: 0.0,
        headingAccuracy: 0.0,
      );
    }

    try {
      return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    } catch (e) {
      return Position(
        latitude: -6.1754,
        longitude: 106.8272,
        timestamp: DateTime.now(),
        accuracy: 1.0,
        altitude: 0.0,
        heading: 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
        altitudeAccuracy: 0.0,
        headingAccuracy: 0.0,
      );
    }
  }
}
