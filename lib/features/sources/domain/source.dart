enum SourceType { aladhan, sharedText, website, calendar, api }

class Source {
  Source({
    required this.id,
    required this.name,
    required this.type,
    required this.timeZone,
    this.city,
    this.country,
    this.websiteUrl,
    this.websiteKeyword,
    this.autoScanEnabled = false,
    this.autoScanHour = 9,
    this.autoScanMinute = 0,
    List<String> websiteTimes = const [],
    this.websiteLastScanDateKey,
    this.latitude,
    this.longitude,
    this.calculationMethod = 3,
    Map<String, int> manualAdjustments = const {},
  }) : websiteTimes = List.unmodifiable(websiteTimes),
       manualAdjustments = Map.unmodifiable(manualAdjustments) {
    if ((latitude == null) != (longitude == null)) {
      throw ArgumentError('Latitude and longitude must be provided together.');
    }
    if (autoScanHour < 0 || autoScanHour > 23) {
      throw ArgumentError.value(autoScanHour, 'autoScanHour');
    }
    if (autoScanMinute < 0 || autoScanMinute > 59) {
      throw ArgumentError.value(autoScanMinute, 'autoScanMinute');
    }
  }

  final String id;
  final String name;
  final SourceType type;
  final String timeZone;
  final String? city;
  final String? country;
  final String? websiteUrl;
  final String? websiteKeyword;
  final bool autoScanEnabled;
  final int autoScanHour;
  final int autoScanMinute;
  final List<String> websiteTimes;
  final String? websiteLastScanDateKey;
  final double? latitude;
  final double? longitude;
  final int calculationMethod;
  final Map<String, int> manualAdjustments;
}
