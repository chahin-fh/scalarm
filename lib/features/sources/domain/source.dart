enum SourceType { aladhan, sharedText, calendar, api }

class Source {
  Source({
    required this.id,
    required this.name,
    required this.type,
    required this.timeZone,
    this.city,
    this.country,
    this.latitude,
    this.longitude,
    this.calculationMethod = 3,
    Map<String, int> manualAdjustments = const {},
  }) : manualAdjustments = Map.unmodifiable(manualAdjustments) {
    if ((latitude == null) != (longitude == null)) {
      throw ArgumentError('Latitude and longitude must be provided together.');
    }
  }

  final String id;
  final String name;
  final SourceType type;
  final String timeZone;
  final String? city;
  final String? country;
  final double? latitude;
  final double? longitude;
  final int calculationMethod;
  final Map<String, int> manualAdjustments;
}
