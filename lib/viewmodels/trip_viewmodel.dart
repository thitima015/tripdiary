import 'package:flutter/material.dart';
import '../models/trip.dart';


class TripViewModel extends ChangeNotifier {
  final List<Trip> _trips = [
    Trip(
      id: '1',
      title: 'ทริปเหนือ 2025',
      description: 'เที่ยวเชียงใหม่ เชียงราย',
      dateRange: '15 ม.ค. - 20 ม.ค. 2568',
      locationInfo: '2 สถานที่',
      days: 6,
      placesCount: 2, // added required parameter
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
      privacy: 'private',
    ),
    Trip(
      id: '2',
      title: 'ทะเลใต้ สงกรานต์',
      description: 'ภูเก็ต กระบี่ สมุย',
      dateRange: '12 เม.ย. - 17 เม.ย. 2568',
      locationInfo: '3 สถานที่',
      days: 5,
      placesCount: 3, // added required parameter
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
      privacy: 'friend',
    ),
  ];

  List<Trip> get trips => _trips;

  void addTrip(Trip trip) {
    _trips.add(trip);
    notifyListeners();
  }
}
