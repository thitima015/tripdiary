// lib/models/trip.dart
class Trip {
  final String id;
  final String title;
  final String description;
  final String dateRange;
  final String locationInfo;
  final int days;
  final int placesCount;
  final String imageUrl;
  final String privacy; // "private", "friend", etc.

  Trip({
    required this.id,
    required this.title,
    required this.description,
    required this.dateRange,
    required this.locationInfo,
    required this.days,
    required this.placesCount,
    required this.imageUrl,
    required this.privacy,
  });
}
