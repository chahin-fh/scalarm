// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SourceEntriesTable extends SourceEntries
    with TableInfo<$SourceEntriesTable, SourceEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourceEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeZoneMeta = const VerificationMeta(
    'timeZone',
  );
  @override
  late final GeneratedColumn<String> timeZone = GeneratedColumn<String>(
    'time_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteUrlMeta = const VerificationMeta(
    'websiteUrl',
  );
  @override
  late final GeneratedColumn<String> websiteUrl = GeneratedColumn<String>(
    'website_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteKeywordMeta = const VerificationMeta(
    'websiteKeyword',
  );
  @override
  late final GeneratedColumn<String> websiteKeyword = GeneratedColumn<String>(
    'website_keyword',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _websiteAutoScanEnabledMeta =
      const VerificationMeta('websiteAutoScanEnabled');
  @override
  late final GeneratedColumn<bool> websiteAutoScanEnabled =
      GeneratedColumn<bool>(
        'website_auto_scan_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("website_auto_scan_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _websiteAutoScanHourMeta =
      const VerificationMeta('websiteAutoScanHour');
  @override
  late final GeneratedColumn<int> websiteAutoScanHour = GeneratedColumn<int>(
    'website_auto_scan_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9),
  );
  static const VerificationMeta _websiteAutoScanMinuteMeta =
      const VerificationMeta('websiteAutoScanMinute');
  @override
  late final GeneratedColumn<int> websiteAutoScanMinute = GeneratedColumn<int>(
    'website_auto_scan_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _websiteTimesJsonMeta = const VerificationMeta(
    'websiteTimesJson',
  );
  @override
  late final GeneratedColumn<String> websiteTimesJson = GeneratedColumn<String>(
    'website_times_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _websiteLastScanDateKeyMeta =
      const VerificationMeta('websiteLastScanDateKey');
  @override
  late final GeneratedColumn<String> websiteLastScanDateKey =
      GeneratedColumn<String>(
        'website_last_scan_date_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _calculationMethodMeta = const VerificationMeta(
    'calculationMethod',
  );
  @override
  late final GeneratedColumn<int> calculationMethod = GeneratedColumn<int>(
    'calculation_method',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _manualAdjustmentsJsonMeta =
      const VerificationMeta('manualAdjustmentsJson');
  @override
  late final GeneratedColumn<String> manualAdjustmentsJson =
      GeneratedColumn<String>(
        'manual_adjustments_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    timeZone,
    city,
    country,
    websiteUrl,
    websiteKeyword,
    websiteAutoScanEnabled,
    websiteAutoScanHour,
    websiteAutoScanMinute,
    websiteTimesJson,
    websiteLastScanDateKey,
    latitude,
    longitude,
    calculationMethod,
    manualAdjustmentsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'source_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SourceEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('time_zone')) {
      context.handle(
        _timeZoneMeta,
        timeZone.isAcceptableOrUnknown(data['time_zone']!, _timeZoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timeZoneMeta);
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    }
    if (data.containsKey('website_url')) {
      context.handle(
        _websiteUrlMeta,
        websiteUrl.isAcceptableOrUnknown(data['website_url']!, _websiteUrlMeta),
      );
    }
    if (data.containsKey('website_keyword')) {
      context.handle(
        _websiteKeywordMeta,
        websiteKeyword.isAcceptableOrUnknown(
          data['website_keyword']!,
          _websiteKeywordMeta,
        ),
      );
    }
    if (data.containsKey('website_auto_scan_enabled')) {
      context.handle(
        _websiteAutoScanEnabledMeta,
        websiteAutoScanEnabled.isAcceptableOrUnknown(
          data['website_auto_scan_enabled']!,
          _websiteAutoScanEnabledMeta,
        ),
      );
    }
    if (data.containsKey('website_auto_scan_hour')) {
      context.handle(
        _websiteAutoScanHourMeta,
        websiteAutoScanHour.isAcceptableOrUnknown(
          data['website_auto_scan_hour']!,
          _websiteAutoScanHourMeta,
        ),
      );
    }
    if (data.containsKey('website_auto_scan_minute')) {
      context.handle(
        _websiteAutoScanMinuteMeta,
        websiteAutoScanMinute.isAcceptableOrUnknown(
          data['website_auto_scan_minute']!,
          _websiteAutoScanMinuteMeta,
        ),
      );
    }
    if (data.containsKey('website_times_json')) {
      context.handle(
        _websiteTimesJsonMeta,
        websiteTimesJson.isAcceptableOrUnknown(
          data['website_times_json']!,
          _websiteTimesJsonMeta,
        ),
      );
    }
    if (data.containsKey('website_last_scan_date_key')) {
      context.handle(
        _websiteLastScanDateKeyMeta,
        websiteLastScanDateKey.isAcceptableOrUnknown(
          data['website_last_scan_date_key']!,
          _websiteLastScanDateKeyMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('calculation_method')) {
      context.handle(
        _calculationMethodMeta,
        calculationMethod.isAcceptableOrUnknown(
          data['calculation_method']!,
          _calculationMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_calculationMethodMeta);
    }
    if (data.containsKey('manual_adjustments_json')) {
      context.handle(
        _manualAdjustmentsJsonMeta,
        manualAdjustmentsJson.isAcceptableOrUnknown(
          data['manual_adjustments_json']!,
          _manualAdjustmentsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manualAdjustmentsJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SourceEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SourceEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      timeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_zone'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      ),
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      ),
      websiteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_url'],
      ),
      websiteKeyword: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_keyword'],
      ),
      websiteAutoScanEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}website_auto_scan_enabled'],
      )!,
      websiteAutoScanHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}website_auto_scan_hour'],
      )!,
      websiteAutoScanMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}website_auto_scan_minute'],
      )!,
      websiteTimesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_times_json'],
      )!,
      websiteLastScanDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}website_last_scan_date_key'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      calculationMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calculation_method'],
      )!,
      manualAdjustmentsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manual_adjustments_json'],
      )!,
    );
  }

  @override
  $SourceEntriesTable createAlias(String alias) {
    return $SourceEntriesTable(attachedDatabase, alias);
  }
}

class SourceEntry extends DataClass implements Insertable<SourceEntry> {
  final String id;
  final String name;
  final String type;
  final String timeZone;
  final String? city;
  final String? country;
  final String? websiteUrl;
  final String? websiteKeyword;
  final bool websiteAutoScanEnabled;
  final int websiteAutoScanHour;
  final int websiteAutoScanMinute;
  final String websiteTimesJson;
  final String? websiteLastScanDateKey;
  final double? latitude;
  final double? longitude;
  final int calculationMethod;
  final String manualAdjustmentsJson;
  const SourceEntry({
    required this.id,
    required this.name,
    required this.type,
    required this.timeZone,
    this.city,
    this.country,
    this.websiteUrl,
    this.websiteKeyword,
    required this.websiteAutoScanEnabled,
    required this.websiteAutoScanHour,
    required this.websiteAutoScanMinute,
    required this.websiteTimesJson,
    this.websiteLastScanDateKey,
    this.latitude,
    this.longitude,
    required this.calculationMethod,
    required this.manualAdjustmentsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['time_zone'] = Variable<String>(timeZone);
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || websiteUrl != null) {
      map['website_url'] = Variable<String>(websiteUrl);
    }
    if (!nullToAbsent || websiteKeyword != null) {
      map['website_keyword'] = Variable<String>(websiteKeyword);
    }
    map['website_auto_scan_enabled'] = Variable<bool>(websiteAutoScanEnabled);
    map['website_auto_scan_hour'] = Variable<int>(websiteAutoScanHour);
    map['website_auto_scan_minute'] = Variable<int>(websiteAutoScanMinute);
    map['website_times_json'] = Variable<String>(websiteTimesJson);
    if (!nullToAbsent || websiteLastScanDateKey != null) {
      map['website_last_scan_date_key'] = Variable<String>(
        websiteLastScanDateKey,
      );
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['calculation_method'] = Variable<int>(calculationMethod);
    map['manual_adjustments_json'] = Variable<String>(manualAdjustmentsJson);
    return map;
  }

  SourceEntriesCompanion toCompanion(bool nullToAbsent) {
    return SourceEntriesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      timeZone: Value(timeZone),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      websiteUrl: websiteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteUrl),
      websiteKeyword: websiteKeyword == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteKeyword),
      websiteAutoScanEnabled: Value(websiteAutoScanEnabled),
      websiteAutoScanHour: Value(websiteAutoScanHour),
      websiteAutoScanMinute: Value(websiteAutoScanMinute),
      websiteTimesJson: Value(websiteTimesJson),
      websiteLastScanDateKey: websiteLastScanDateKey == null && nullToAbsent
          ? const Value.absent()
          : Value(websiteLastScanDateKey),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      calculationMethod: Value(calculationMethod),
      manualAdjustmentsJson: Value(manualAdjustmentsJson),
    );
  }

  factory SourceEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SourceEntry(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      timeZone: serializer.fromJson<String>(json['timeZone']),
      city: serializer.fromJson<String?>(json['city']),
      country: serializer.fromJson<String?>(json['country']),
      websiteUrl: serializer.fromJson<String?>(json['websiteUrl']),
      websiteKeyword: serializer.fromJson<String?>(json['websiteKeyword']),
      websiteAutoScanEnabled: serializer.fromJson<bool>(
        json['websiteAutoScanEnabled'],
      ),
      websiteAutoScanHour: serializer.fromJson<int>(
        json['websiteAutoScanHour'],
      ),
      websiteAutoScanMinute: serializer.fromJson<int>(
        json['websiteAutoScanMinute'],
      ),
      websiteTimesJson: serializer.fromJson<String>(json['websiteTimesJson']),
      websiteLastScanDateKey: serializer.fromJson<String?>(
        json['websiteLastScanDateKey'],
      ),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      calculationMethod: serializer.fromJson<int>(json['calculationMethod']),
      manualAdjustmentsJson: serializer.fromJson<String>(
        json['manualAdjustmentsJson'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'timeZone': serializer.toJson<String>(timeZone),
      'city': serializer.toJson<String?>(city),
      'country': serializer.toJson<String?>(country),
      'websiteUrl': serializer.toJson<String?>(websiteUrl),
      'websiteKeyword': serializer.toJson<String?>(websiteKeyword),
      'websiteAutoScanEnabled': serializer.toJson<bool>(websiteAutoScanEnabled),
      'websiteAutoScanHour': serializer.toJson<int>(websiteAutoScanHour),
      'websiteAutoScanMinute': serializer.toJson<int>(websiteAutoScanMinute),
      'websiteTimesJson': serializer.toJson<String>(websiteTimesJson),
      'websiteLastScanDateKey': serializer.toJson<String?>(
        websiteLastScanDateKey,
      ),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'calculationMethod': serializer.toJson<int>(calculationMethod),
      'manualAdjustmentsJson': serializer.toJson<String>(manualAdjustmentsJson),
    };
  }

  SourceEntry copyWith({
    String? id,
    String? name,
    String? type,
    String? timeZone,
    Value<String?> city = const Value.absent(),
    Value<String?> country = const Value.absent(),
    Value<String?> websiteUrl = const Value.absent(),
    Value<String?> websiteKeyword = const Value.absent(),
    bool? websiteAutoScanEnabled,
    int? websiteAutoScanHour,
    int? websiteAutoScanMinute,
    String? websiteTimesJson,
    Value<String?> websiteLastScanDateKey = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    int? calculationMethod,
    String? manualAdjustmentsJson,
  }) => SourceEntry(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    timeZone: timeZone ?? this.timeZone,
    city: city.present ? city.value : this.city,
    country: country.present ? country.value : this.country,
    websiteUrl: websiteUrl.present ? websiteUrl.value : this.websiteUrl,
    websiteKeyword: websiteKeyword.present
        ? websiteKeyword.value
        : this.websiteKeyword,
    websiteAutoScanEnabled:
        websiteAutoScanEnabled ?? this.websiteAutoScanEnabled,
    websiteAutoScanHour: websiteAutoScanHour ?? this.websiteAutoScanHour,
    websiteAutoScanMinute: websiteAutoScanMinute ?? this.websiteAutoScanMinute,
    websiteTimesJson: websiteTimesJson ?? this.websiteTimesJson,
    websiteLastScanDateKey: websiteLastScanDateKey.present
        ? websiteLastScanDateKey.value
        : this.websiteLastScanDateKey,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    calculationMethod: calculationMethod ?? this.calculationMethod,
    manualAdjustmentsJson: manualAdjustmentsJson ?? this.manualAdjustmentsJson,
  );
  SourceEntry copyWithCompanion(SourceEntriesCompanion data) {
    return SourceEntry(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      timeZone: data.timeZone.present ? data.timeZone.value : this.timeZone,
      city: data.city.present ? data.city.value : this.city,
      country: data.country.present ? data.country.value : this.country,
      websiteUrl: data.websiteUrl.present
          ? data.websiteUrl.value
          : this.websiteUrl,
      websiteKeyword: data.websiteKeyword.present
          ? data.websiteKeyword.value
          : this.websiteKeyword,
      websiteAutoScanEnabled: data.websiteAutoScanEnabled.present
          ? data.websiteAutoScanEnabled.value
          : this.websiteAutoScanEnabled,
      websiteAutoScanHour: data.websiteAutoScanHour.present
          ? data.websiteAutoScanHour.value
          : this.websiteAutoScanHour,
      websiteAutoScanMinute: data.websiteAutoScanMinute.present
          ? data.websiteAutoScanMinute.value
          : this.websiteAutoScanMinute,
      websiteTimesJson: data.websiteTimesJson.present
          ? data.websiteTimesJson.value
          : this.websiteTimesJson,
      websiteLastScanDateKey: data.websiteLastScanDateKey.present
          ? data.websiteLastScanDateKey.value
          : this.websiteLastScanDateKey,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      calculationMethod: data.calculationMethod.present
          ? data.calculationMethod.value
          : this.calculationMethod,
      manualAdjustmentsJson: data.manualAdjustmentsJson.present
          ? data.manualAdjustmentsJson.value
          : this.manualAdjustmentsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SourceEntry(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('timeZone: $timeZone, ')
          ..write('city: $city, ')
          ..write('country: $country, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('websiteKeyword: $websiteKeyword, ')
          ..write('websiteAutoScanEnabled: $websiteAutoScanEnabled, ')
          ..write('websiteAutoScanHour: $websiteAutoScanHour, ')
          ..write('websiteAutoScanMinute: $websiteAutoScanMinute, ')
          ..write('websiteTimesJson: $websiteTimesJson, ')
          ..write('websiteLastScanDateKey: $websiteLastScanDateKey, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('calculationMethod: $calculationMethod, ')
          ..write('manualAdjustmentsJson: $manualAdjustmentsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    timeZone,
    city,
    country,
    websiteUrl,
    websiteKeyword,
    websiteAutoScanEnabled,
    websiteAutoScanHour,
    websiteAutoScanMinute,
    websiteTimesJson,
    websiteLastScanDateKey,
    latitude,
    longitude,
    calculationMethod,
    manualAdjustmentsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SourceEntry &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.timeZone == this.timeZone &&
          other.city == this.city &&
          other.country == this.country &&
          other.websiteUrl == this.websiteUrl &&
          other.websiteKeyword == this.websiteKeyword &&
          other.websiteAutoScanEnabled == this.websiteAutoScanEnabled &&
          other.websiteAutoScanHour == this.websiteAutoScanHour &&
          other.websiteAutoScanMinute == this.websiteAutoScanMinute &&
          other.websiteTimesJson == this.websiteTimesJson &&
          other.websiteLastScanDateKey == this.websiteLastScanDateKey &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.calculationMethod == this.calculationMethod &&
          other.manualAdjustmentsJson == this.manualAdjustmentsJson);
}

class SourceEntriesCompanion extends UpdateCompanion<SourceEntry> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> timeZone;
  final Value<String?> city;
  final Value<String?> country;
  final Value<String?> websiteUrl;
  final Value<String?> websiteKeyword;
  final Value<bool> websiteAutoScanEnabled;
  final Value<int> websiteAutoScanHour;
  final Value<int> websiteAutoScanMinute;
  final Value<String> websiteTimesJson;
  final Value<String?> websiteLastScanDateKey;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<int> calculationMethod;
  final Value<String> manualAdjustmentsJson;
  final Value<int> rowid;
  const SourceEntriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.timeZone = const Value.absent(),
    this.city = const Value.absent(),
    this.country = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.websiteKeyword = const Value.absent(),
    this.websiteAutoScanEnabled = const Value.absent(),
    this.websiteAutoScanHour = const Value.absent(),
    this.websiteAutoScanMinute = const Value.absent(),
    this.websiteTimesJson = const Value.absent(),
    this.websiteLastScanDateKey = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.calculationMethod = const Value.absent(),
    this.manualAdjustmentsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SourceEntriesCompanion.insert({
    required String id,
    required String name,
    required String type,
    required String timeZone,
    this.city = const Value.absent(),
    this.country = const Value.absent(),
    this.websiteUrl = const Value.absent(),
    this.websiteKeyword = const Value.absent(),
    this.websiteAutoScanEnabled = const Value.absent(),
    this.websiteAutoScanHour = const Value.absent(),
    this.websiteAutoScanMinute = const Value.absent(),
    this.websiteTimesJson = const Value.absent(),
    this.websiteLastScanDateKey = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    required int calculationMethod,
    required String manualAdjustmentsJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       type = Value(type),
       timeZone = Value(timeZone),
       calculationMethod = Value(calculationMethod),
       manualAdjustmentsJson = Value(manualAdjustmentsJson);
  static Insertable<SourceEntry> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? timeZone,
    Expression<String>? city,
    Expression<String>? country,
    Expression<String>? websiteUrl,
    Expression<String>? websiteKeyword,
    Expression<bool>? websiteAutoScanEnabled,
    Expression<int>? websiteAutoScanHour,
    Expression<int>? websiteAutoScanMinute,
    Expression<String>? websiteTimesJson,
    Expression<String>? websiteLastScanDateKey,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? calculationMethod,
    Expression<String>? manualAdjustmentsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (timeZone != null) 'time_zone': timeZone,
      if (city != null) 'city': city,
      if (country != null) 'country': country,
      if (websiteUrl != null) 'website_url': websiteUrl,
      if (websiteKeyword != null) 'website_keyword': websiteKeyword,
      if (websiteAutoScanEnabled != null)
        'website_auto_scan_enabled': websiteAutoScanEnabled,
      if (websiteAutoScanHour != null)
        'website_auto_scan_hour': websiteAutoScanHour,
      if (websiteAutoScanMinute != null)
        'website_auto_scan_minute': websiteAutoScanMinute,
      if (websiteTimesJson != null) 'website_times_json': websiteTimesJson,
      if (websiteLastScanDateKey != null)
        'website_last_scan_date_key': websiteLastScanDateKey,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (calculationMethod != null) 'calculation_method': calculationMethod,
      if (manualAdjustmentsJson != null)
        'manual_adjustments_json': manualAdjustmentsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SourceEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? timeZone,
    Value<String?>? city,
    Value<String?>? country,
    Value<String?>? websiteUrl,
    Value<String?>? websiteKeyword,
    Value<bool>? websiteAutoScanEnabled,
    Value<int>? websiteAutoScanHour,
    Value<int>? websiteAutoScanMinute,
    Value<String>? websiteTimesJson,
    Value<String?>? websiteLastScanDateKey,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<int>? calculationMethod,
    Value<String>? manualAdjustmentsJson,
    Value<int>? rowid,
  }) {
    return SourceEntriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      timeZone: timeZone ?? this.timeZone,
      city: city ?? this.city,
      country: country ?? this.country,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      websiteKeyword: websiteKeyword ?? this.websiteKeyword,
      websiteAutoScanEnabled:
          websiteAutoScanEnabled ?? this.websiteAutoScanEnabled,
      websiteAutoScanHour: websiteAutoScanHour ?? this.websiteAutoScanHour,
      websiteAutoScanMinute:
          websiteAutoScanMinute ?? this.websiteAutoScanMinute,
      websiteTimesJson: websiteTimesJson ?? this.websiteTimesJson,
      websiteLastScanDateKey:
          websiteLastScanDateKey ?? this.websiteLastScanDateKey,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      calculationMethod: calculationMethod ?? this.calculationMethod,
      manualAdjustmentsJson:
          manualAdjustmentsJson ?? this.manualAdjustmentsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (timeZone.present) {
      map['time_zone'] = Variable<String>(timeZone.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (websiteUrl.present) {
      map['website_url'] = Variable<String>(websiteUrl.value);
    }
    if (websiteKeyword.present) {
      map['website_keyword'] = Variable<String>(websiteKeyword.value);
    }
    if (websiteAutoScanEnabled.present) {
      map['website_auto_scan_enabled'] = Variable<bool>(
        websiteAutoScanEnabled.value,
      );
    }
    if (websiteAutoScanHour.present) {
      map['website_auto_scan_hour'] = Variable<int>(websiteAutoScanHour.value);
    }
    if (websiteAutoScanMinute.present) {
      map['website_auto_scan_minute'] = Variable<int>(
        websiteAutoScanMinute.value,
      );
    }
    if (websiteTimesJson.present) {
      map['website_times_json'] = Variable<String>(websiteTimesJson.value);
    }
    if (websiteLastScanDateKey.present) {
      map['website_last_scan_date_key'] = Variable<String>(
        websiteLastScanDateKey.value,
      );
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (calculationMethod.present) {
      map['calculation_method'] = Variable<int>(calculationMethod.value);
    }
    if (manualAdjustmentsJson.present) {
      map['manual_adjustments_json'] = Variable<String>(
        manualAdjustmentsJson.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourceEntriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('timeZone: $timeZone, ')
          ..write('city: $city, ')
          ..write('country: $country, ')
          ..write('websiteUrl: $websiteUrl, ')
          ..write('websiteKeyword: $websiteKeyword, ')
          ..write('websiteAutoScanEnabled: $websiteAutoScanEnabled, ')
          ..write('websiteAutoScanHour: $websiteAutoScanHour, ')
          ..write('websiteAutoScanMinute: $websiteAutoScanMinute, ')
          ..write('websiteTimesJson: $websiteTimesJson, ')
          ..write('websiteLastScanDateKey: $websiteLastScanDateKey, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('calculationMethod: $calculationMethod, ')
          ..write('manualAdjustmentsJson: $manualAdjustmentsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RuleEntriesTable extends RuleEntries
    with TableInfo<$RuleEntriesTable, RuleEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RuleEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleFilterMeta = const VerificationMeta(
    'titleFilter',
  );
  @override
  late final GeneratedColumn<String> titleFilter = GeneratedColumn<String>(
    'title_filter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _daysOfWeekJsonMeta = const VerificationMeta(
    'daysOfWeekJson',
  );
  @override
  late final GeneratedColumn<String> daysOfWeekJson = GeneratedColumn<String>(
    'days_of_week_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextNEventsMeta = const VerificationMeta(
    'nextNEvents',
  );
  @override
  late final GeneratedColumn<int> nextNEvents = GeneratedColumn<int>(
    'next_n_events',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderCountMeta = const VerificationMeta(
    'reminderCount',
  );
  @override
  late final GeneratedColumn<int> reminderCount = GeneratedColumn<int>(
    'reminder_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _reminderIntervalMinutesMeta =
      const VerificationMeta('reminderIntervalMinutes');
  @override
  late final GeneratedColumn<int> reminderIntervalMinutes =
      GeneratedColumn<int>(
        'reminder_interval_minutes',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _reminderIntervalSecondsMeta =
      const VerificationMeta('reminderIntervalSeconds');
  @override
  late final GeneratedColumn<int> reminderIntervalSeconds =
      GeneratedColumn<int>(
        'reminder_interval_seconds',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soundMeta = const VerificationMeta('sound');
  @override
  late final GeneratedColumn<String> sound = GeneratedColumn<String>(
    'sound',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceId,
    titleFilter,
    daysOfWeekJson,
    nextNEvents,
    offsetMinutes,
    reminderCount,
    reminderIntervalMinutes,
    reminderIntervalSeconds,
    label,
    sound,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rule_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<RuleEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('title_filter')) {
      context.handle(
        _titleFilterMeta,
        titleFilter.isAcceptableOrUnknown(
          data['title_filter']!,
          _titleFilterMeta,
        ),
      );
    }
    if (data.containsKey('days_of_week_json')) {
      context.handle(
        _daysOfWeekJsonMeta,
        daysOfWeekJson.isAcceptableOrUnknown(
          data['days_of_week_json']!,
          _daysOfWeekJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_daysOfWeekJsonMeta);
    }
    if (data.containsKey('next_n_events')) {
      context.handle(
        _nextNEventsMeta,
        nextNEvents.isAcceptableOrUnknown(
          data['next_n_events']!,
          _nextNEventsMeta,
        ),
      );
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offsetMinutesMeta);
    }
    if (data.containsKey('reminder_count')) {
      context.handle(
        _reminderCountMeta,
        reminderCount.isAcceptableOrUnknown(
          data['reminder_count']!,
          _reminderCountMeta,
        ),
      );
    }
    if (data.containsKey('reminder_interval_minutes')) {
      context.handle(
        _reminderIntervalMinutesMeta,
        reminderIntervalMinutes.isAcceptableOrUnknown(
          data['reminder_interval_minutes']!,
          _reminderIntervalMinutesMeta,
        ),
      );
    }
    if (data.containsKey('reminder_interval_seconds')) {
      context.handle(
        _reminderIntervalSecondsMeta,
        reminderIntervalSeconds.isAcceptableOrUnknown(
          data['reminder_interval_seconds']!,
          _reminderIntervalSecondsMeta,
        ),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('sound')) {
      context.handle(
        _soundMeta,
        sound.isAcceptableOrUnknown(data['sound']!, _soundMeta),
      );
    } else if (isInserting) {
      context.missing(_soundMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RuleEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RuleEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
      titleFilter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_filter'],
      ),
      daysOfWeekJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}days_of_week_json'],
      )!,
      nextNEvents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_n_events'],
      ),
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      reminderCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_count'],
      )!,
      reminderIntervalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_interval_minutes'],
      )!,
      reminderIntervalSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_interval_seconds'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      sound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $RuleEntriesTable createAlias(String alias) {
    return $RuleEntriesTable(attachedDatabase, alias);
  }
}

class RuleEntry extends DataClass implements Insertable<RuleEntry> {
  final String id;
  final String sourceId;
  final String? titleFilter;
  final String daysOfWeekJson;
  final int? nextNEvents;
  final int offsetMinutes;
  final int reminderCount;
  final int reminderIntervalMinutes;
  final int reminderIntervalSeconds;
  final String label;
  final String sound;
  final bool enabled;
  const RuleEntry({
    required this.id,
    required this.sourceId,
    this.titleFilter,
    required this.daysOfWeekJson,
    this.nextNEvents,
    required this.offsetMinutes,
    required this.reminderCount,
    required this.reminderIntervalMinutes,
    required this.reminderIntervalSeconds,
    required this.label,
    required this.sound,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_id'] = Variable<String>(sourceId);
    if (!nullToAbsent || titleFilter != null) {
      map['title_filter'] = Variable<String>(titleFilter);
    }
    map['days_of_week_json'] = Variable<String>(daysOfWeekJson);
    if (!nullToAbsent || nextNEvents != null) {
      map['next_n_events'] = Variable<int>(nextNEvents);
    }
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['reminder_count'] = Variable<int>(reminderCount);
    map['reminder_interval_minutes'] = Variable<int>(reminderIntervalMinutes);
    map['reminder_interval_seconds'] = Variable<int>(reminderIntervalSeconds);
    map['label'] = Variable<String>(label);
    map['sound'] = Variable<String>(sound);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  RuleEntriesCompanion toCompanion(bool nullToAbsent) {
    return RuleEntriesCompanion(
      id: Value(id),
      sourceId: Value(sourceId),
      titleFilter: titleFilter == null && nullToAbsent
          ? const Value.absent()
          : Value(titleFilter),
      daysOfWeekJson: Value(daysOfWeekJson),
      nextNEvents: nextNEvents == null && nullToAbsent
          ? const Value.absent()
          : Value(nextNEvents),
      offsetMinutes: Value(offsetMinutes),
      reminderCount: Value(reminderCount),
      reminderIntervalMinutes: Value(reminderIntervalMinutes),
      reminderIntervalSeconds: Value(reminderIntervalSeconds),
      label: Value(label),
      sound: Value(sound),
      enabled: Value(enabled),
    );
  }

  factory RuleEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RuleEntry(
      id: serializer.fromJson<String>(json['id']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      titleFilter: serializer.fromJson<String?>(json['titleFilter']),
      daysOfWeekJson: serializer.fromJson<String>(json['daysOfWeekJson']),
      nextNEvents: serializer.fromJson<int?>(json['nextNEvents']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      reminderCount: serializer.fromJson<int>(json['reminderCount']),
      reminderIntervalMinutes: serializer.fromJson<int>(
        json['reminderIntervalMinutes'],
      ),
      reminderIntervalSeconds: serializer.fromJson<int>(
        json['reminderIntervalSeconds'],
      ),
      label: serializer.fromJson<String>(json['label']),
      sound: serializer.fromJson<String>(json['sound']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceId': serializer.toJson<String>(sourceId),
      'titleFilter': serializer.toJson<String?>(titleFilter),
      'daysOfWeekJson': serializer.toJson<String>(daysOfWeekJson),
      'nextNEvents': serializer.toJson<int?>(nextNEvents),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'reminderCount': serializer.toJson<int>(reminderCount),
      'reminderIntervalMinutes': serializer.toJson<int>(
        reminderIntervalMinutes,
      ),
      'reminderIntervalSeconds': serializer.toJson<int>(
        reminderIntervalSeconds,
      ),
      'label': serializer.toJson<String>(label),
      'sound': serializer.toJson<String>(sound),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  RuleEntry copyWith({
    String? id,
    String? sourceId,
    Value<String?> titleFilter = const Value.absent(),
    String? daysOfWeekJson,
    Value<int?> nextNEvents = const Value.absent(),
    int? offsetMinutes,
    int? reminderCount,
    int? reminderIntervalMinutes,
    int? reminderIntervalSeconds,
    String? label,
    String? sound,
    bool? enabled,
  }) => RuleEntry(
    id: id ?? this.id,
    sourceId: sourceId ?? this.sourceId,
    titleFilter: titleFilter.present ? titleFilter.value : this.titleFilter,
    daysOfWeekJson: daysOfWeekJson ?? this.daysOfWeekJson,
    nextNEvents: nextNEvents.present ? nextNEvents.value : this.nextNEvents,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    reminderCount: reminderCount ?? this.reminderCount,
    reminderIntervalMinutes:
        reminderIntervalMinutes ?? this.reminderIntervalMinutes,
    reminderIntervalSeconds:
        reminderIntervalSeconds ?? this.reminderIntervalSeconds,
    label: label ?? this.label,
    sound: sound ?? this.sound,
    enabled: enabled ?? this.enabled,
  );
  RuleEntry copyWithCompanion(RuleEntriesCompanion data) {
    return RuleEntry(
      id: data.id.present ? data.id.value : this.id,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      titleFilter: data.titleFilter.present
          ? data.titleFilter.value
          : this.titleFilter,
      daysOfWeekJson: data.daysOfWeekJson.present
          ? data.daysOfWeekJson.value
          : this.daysOfWeekJson,
      nextNEvents: data.nextNEvents.present
          ? data.nextNEvents.value
          : this.nextNEvents,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      reminderCount: data.reminderCount.present
          ? data.reminderCount.value
          : this.reminderCount,
      reminderIntervalMinutes: data.reminderIntervalMinutes.present
          ? data.reminderIntervalMinutes.value
          : this.reminderIntervalMinutes,
      reminderIntervalSeconds: data.reminderIntervalSeconds.present
          ? data.reminderIntervalSeconds.value
          : this.reminderIntervalSeconds,
      label: data.label.present ? data.label.value : this.label,
      sound: data.sound.present ? data.sound.value : this.sound,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RuleEntry(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('titleFilter: $titleFilter, ')
          ..write('daysOfWeekJson: $daysOfWeekJson, ')
          ..write('nextNEvents: $nextNEvents, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('reminderCount: $reminderCount, ')
          ..write('reminderIntervalMinutes: $reminderIntervalMinutes, ')
          ..write('reminderIntervalSeconds: $reminderIntervalSeconds, ')
          ..write('label: $label, ')
          ..write('sound: $sound, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceId,
    titleFilter,
    daysOfWeekJson,
    nextNEvents,
    offsetMinutes,
    reminderCount,
    reminderIntervalMinutes,
    reminderIntervalSeconds,
    label,
    sound,
    enabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RuleEntry &&
          other.id == this.id &&
          other.sourceId == this.sourceId &&
          other.titleFilter == this.titleFilter &&
          other.daysOfWeekJson == this.daysOfWeekJson &&
          other.nextNEvents == this.nextNEvents &&
          other.offsetMinutes == this.offsetMinutes &&
          other.reminderCount == this.reminderCount &&
          other.reminderIntervalMinutes == this.reminderIntervalMinutes &&
          other.reminderIntervalSeconds == this.reminderIntervalSeconds &&
          other.label == this.label &&
          other.sound == this.sound &&
          other.enabled == this.enabled);
}

class RuleEntriesCompanion extends UpdateCompanion<RuleEntry> {
  final Value<String> id;
  final Value<String> sourceId;
  final Value<String?> titleFilter;
  final Value<String> daysOfWeekJson;
  final Value<int?> nextNEvents;
  final Value<int> offsetMinutes;
  final Value<int> reminderCount;
  final Value<int> reminderIntervalMinutes;
  final Value<int> reminderIntervalSeconds;
  final Value<String> label;
  final Value<String> sound;
  final Value<bool> enabled;
  final Value<int> rowid;
  const RuleEntriesCompanion({
    this.id = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.titleFilter = const Value.absent(),
    this.daysOfWeekJson = const Value.absent(),
    this.nextNEvents = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.reminderCount = const Value.absent(),
    this.reminderIntervalMinutes = const Value.absent(),
    this.reminderIntervalSeconds = const Value.absent(),
    this.label = const Value.absent(),
    this.sound = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RuleEntriesCompanion.insert({
    required String id,
    required String sourceId,
    this.titleFilter = const Value.absent(),
    required String daysOfWeekJson,
    this.nextNEvents = const Value.absent(),
    required int offsetMinutes,
    this.reminderCount = const Value.absent(),
    this.reminderIntervalMinutes = const Value.absent(),
    this.reminderIntervalSeconds = const Value.absent(),
    required String label,
    required String sound,
    required bool enabled,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sourceId = Value(sourceId),
       daysOfWeekJson = Value(daysOfWeekJson),
       offsetMinutes = Value(offsetMinutes),
       label = Value(label),
       sound = Value(sound),
       enabled = Value(enabled);
  static Insertable<RuleEntry> custom({
    Expression<String>? id,
    Expression<String>? sourceId,
    Expression<String>? titleFilter,
    Expression<String>? daysOfWeekJson,
    Expression<int>? nextNEvents,
    Expression<int>? offsetMinutes,
    Expression<int>? reminderCount,
    Expression<int>? reminderIntervalMinutes,
    Expression<int>? reminderIntervalSeconds,
    Expression<String>? label,
    Expression<String>? sound,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceId != null) 'source_id': sourceId,
      if (titleFilter != null) 'title_filter': titleFilter,
      if (daysOfWeekJson != null) 'days_of_week_json': daysOfWeekJson,
      if (nextNEvents != null) 'next_n_events': nextNEvents,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (reminderCount != null) 'reminder_count': reminderCount,
      if (reminderIntervalMinutes != null)
        'reminder_interval_minutes': reminderIntervalMinutes,
      if (reminderIntervalSeconds != null)
        'reminder_interval_seconds': reminderIntervalSeconds,
      if (label != null) 'label': label,
      if (sound != null) 'sound': sound,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RuleEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? sourceId,
    Value<String?>? titleFilter,
    Value<String>? daysOfWeekJson,
    Value<int?>? nextNEvents,
    Value<int>? offsetMinutes,
    Value<int>? reminderCount,
    Value<int>? reminderIntervalMinutes,
    Value<int>? reminderIntervalSeconds,
    Value<String>? label,
    Value<String>? sound,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return RuleEntriesCompanion(
      id: id ?? this.id,
      sourceId: sourceId ?? this.sourceId,
      titleFilter: titleFilter ?? this.titleFilter,
      daysOfWeekJson: daysOfWeekJson ?? this.daysOfWeekJson,
      nextNEvents: nextNEvents ?? this.nextNEvents,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      reminderCount: reminderCount ?? this.reminderCount,
      reminderIntervalMinutes:
          reminderIntervalMinutes ?? this.reminderIntervalMinutes,
      reminderIntervalSeconds:
          reminderIntervalSeconds ?? this.reminderIntervalSeconds,
      label: label ?? this.label,
      sound: sound ?? this.sound,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (titleFilter.present) {
      map['title_filter'] = Variable<String>(titleFilter.value);
    }
    if (daysOfWeekJson.present) {
      map['days_of_week_json'] = Variable<String>(daysOfWeekJson.value);
    }
    if (nextNEvents.present) {
      map['next_n_events'] = Variable<int>(nextNEvents.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (reminderCount.present) {
      map['reminder_count'] = Variable<int>(reminderCount.value);
    }
    if (reminderIntervalMinutes.present) {
      map['reminder_interval_minutes'] = Variable<int>(
        reminderIntervalMinutes.value,
      );
    }
    if (reminderIntervalSeconds.present) {
      map['reminder_interval_seconds'] = Variable<int>(
        reminderIntervalSeconds.value,
      );
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (sound.present) {
      map['sound'] = Variable<String>(sound.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RuleEntriesCompanion(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('titleFilter: $titleFilter, ')
          ..write('daysOfWeekJson: $daysOfWeekJson, ')
          ..write('nextNEvents: $nextNEvents, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('reminderCount: $reminderCount, ')
          ..write('reminderIntervalMinutes: $reminderIntervalMinutes, ')
          ..write('reminderIntervalSeconds: $reminderIntervalSeconds, ')
          ..write('label: $label, ')
          ..write('sound: $sound, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImportedEventEntriesTable extends ImportedEventEntries
    with TableInfo<$ImportedEventEntriesTable, ImportedEventEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportedEventEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtUtcMeta = const VerificationMeta(
    'startAtUtc',
  );
  @override
  late final GeneratedColumn<int> startAtUtc = GeneratedColumn<int>(
    'start_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimeZoneMeta = const VerificationMeta(
    'sourceTimeZone',
  );
  @override
  late final GeneratedColumn<String> sourceTimeZone = GeneratedColumn<String>(
    'source_time_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceId,
    title,
    startAtUtc,
    sourceTimeZone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'imported_event_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportedEventEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('start_at_utc')) {
      context.handle(
        _startAtUtcMeta,
        startAtUtc.isAcceptableOrUnknown(
          data['start_at_utc']!,
          _startAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startAtUtcMeta);
    }
    if (data.containsKey('source_time_zone')) {
      context.handle(
        _sourceTimeZoneMeta,
        sourceTimeZone.isAcceptableOrUnknown(
          data['source_time_zone']!,
          _sourceTimeZoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimeZoneMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImportedEventEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportedEventEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      startAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at_utc'],
      )!,
      sourceTimeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_time_zone'],
      )!,
    );
  }

  @override
  $ImportedEventEntriesTable createAlias(String alias) {
    return $ImportedEventEntriesTable(attachedDatabase, alias);
  }
}

class ImportedEventEntry extends DataClass
    implements Insertable<ImportedEventEntry> {
  final String id;
  final String sourceId;
  final String title;
  final int startAtUtc;
  final String sourceTimeZone;
  const ImportedEventEntry({
    required this.id,
    required this.sourceId,
    required this.title,
    required this.startAtUtc,
    required this.sourceTimeZone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_id'] = Variable<String>(sourceId);
    map['title'] = Variable<String>(title);
    map['start_at_utc'] = Variable<int>(startAtUtc);
    map['source_time_zone'] = Variable<String>(sourceTimeZone);
    return map;
  }

  ImportedEventEntriesCompanion toCompanion(bool nullToAbsent) {
    return ImportedEventEntriesCompanion(
      id: Value(id),
      sourceId: Value(sourceId),
      title: Value(title),
      startAtUtc: Value(startAtUtc),
      sourceTimeZone: Value(sourceTimeZone),
    );
  }

  factory ImportedEventEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportedEventEntry(
      id: serializer.fromJson<String>(json['id']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      title: serializer.fromJson<String>(json['title']),
      startAtUtc: serializer.fromJson<int>(json['startAtUtc']),
      sourceTimeZone: serializer.fromJson<String>(json['sourceTimeZone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceId': serializer.toJson<String>(sourceId),
      'title': serializer.toJson<String>(title),
      'startAtUtc': serializer.toJson<int>(startAtUtc),
      'sourceTimeZone': serializer.toJson<String>(sourceTimeZone),
    };
  }

  ImportedEventEntry copyWith({
    String? id,
    String? sourceId,
    String? title,
    int? startAtUtc,
    String? sourceTimeZone,
  }) => ImportedEventEntry(
    id: id ?? this.id,
    sourceId: sourceId ?? this.sourceId,
    title: title ?? this.title,
    startAtUtc: startAtUtc ?? this.startAtUtc,
    sourceTimeZone: sourceTimeZone ?? this.sourceTimeZone,
  );
  ImportedEventEntry copyWithCompanion(ImportedEventEntriesCompanion data) {
    return ImportedEventEntry(
      id: data.id.present ? data.id.value : this.id,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      title: data.title.present ? data.title.value : this.title,
      startAtUtc: data.startAtUtc.present
          ? data.startAtUtc.value
          : this.startAtUtc,
      sourceTimeZone: data.sourceTimeZone.present
          ? data.sourceTimeZone.value
          : this.sourceTimeZone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportedEventEntry(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('title: $title, ')
          ..write('startAtUtc: $startAtUtc, ')
          ..write('sourceTimeZone: $sourceTimeZone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sourceId, title, startAtUtc, sourceTimeZone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportedEventEntry &&
          other.id == this.id &&
          other.sourceId == this.sourceId &&
          other.title == this.title &&
          other.startAtUtc == this.startAtUtc &&
          other.sourceTimeZone == this.sourceTimeZone);
}

class ImportedEventEntriesCompanion
    extends UpdateCompanion<ImportedEventEntry> {
  final Value<String> id;
  final Value<String> sourceId;
  final Value<String> title;
  final Value<int> startAtUtc;
  final Value<String> sourceTimeZone;
  final Value<int> rowid;
  const ImportedEventEntriesCompanion({
    this.id = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.title = const Value.absent(),
    this.startAtUtc = const Value.absent(),
    this.sourceTimeZone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportedEventEntriesCompanion.insert({
    required String id,
    required String sourceId,
    required String title,
    required int startAtUtc,
    required String sourceTimeZone,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sourceId = Value(sourceId),
       title = Value(title),
       startAtUtc = Value(startAtUtc),
       sourceTimeZone = Value(sourceTimeZone);
  static Insertable<ImportedEventEntry> custom({
    Expression<String>? id,
    Expression<String>? sourceId,
    Expression<String>? title,
    Expression<int>? startAtUtc,
    Expression<String>? sourceTimeZone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceId != null) 'source_id': sourceId,
      if (title != null) 'title': title,
      if (startAtUtc != null) 'start_at_utc': startAtUtc,
      if (sourceTimeZone != null) 'source_time_zone': sourceTimeZone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportedEventEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? sourceId,
    Value<String>? title,
    Value<int>? startAtUtc,
    Value<String>? sourceTimeZone,
    Value<int>? rowid,
  }) {
    return ImportedEventEntriesCompanion(
      id: id ?? this.id,
      sourceId: sourceId ?? this.sourceId,
      title: title ?? this.title,
      startAtUtc: startAtUtc ?? this.startAtUtc,
      sourceTimeZone: sourceTimeZone ?? this.sourceTimeZone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startAtUtc.present) {
      map['start_at_utc'] = Variable<int>(startAtUtc.value);
    }
    if (sourceTimeZone.present) {
      map['source_time_zone'] = Variable<String>(sourceTimeZone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportedEventEntriesCompanion(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('title: $title, ')
          ..write('startAtUtc: $startAtUtc, ')
          ..write('sourceTimeZone: $sourceTimeZone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScheduledAlarmEntriesTable extends ScheduledAlarmEntries
    with TableInfo<$ScheduledAlarmEntriesTable, ScheduledAlarmEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduledAlarmEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleIdMeta = const VerificationMeta('ruleId');
  @override
  late final GeneratedColumn<String> ruleId = GeneratedColumn<String>(
    'rule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledAtUtcMeta = const VerificationMeta(
    'scheduledAtUtc',
  );
  @override
  late final GeneratedColumn<int> scheduledAtUtc = GeneratedColumn<int>(
    'scheduled_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTimeZoneMeta = const VerificationMeta(
    'sourceTimeZone',
  );
  @override
  late final GeneratedColumn<String> sourceTimeZone = GeneratedColumn<String>(
    'source_time_zone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soundMeta = const VerificationMeta('sound');
  @override
  late final GeneratedColumn<String> sound = GeneratedColumn<String>(
    'sound',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    eventId,
    ruleId,
    scheduledAtUtc,
    sourceTimeZone,
    label,
    sound,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scheduled_alarm_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduledAlarmEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('rule_id')) {
      context.handle(
        _ruleIdMeta,
        ruleId.isAcceptableOrUnknown(data['rule_id']!, _ruleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ruleIdMeta);
    }
    if (data.containsKey('scheduled_at_utc')) {
      context.handle(
        _scheduledAtUtcMeta,
        scheduledAtUtc.isAcceptableOrUnknown(
          data['scheduled_at_utc']!,
          _scheduledAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledAtUtcMeta);
    }
    if (data.containsKey('source_time_zone')) {
      context.handle(
        _sourceTimeZoneMeta,
        sourceTimeZone.isAcceptableOrUnknown(
          data['source_time_zone']!,
          _sourceTimeZoneMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceTimeZoneMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('sound')) {
      context.handle(
        _soundMeta,
        sound.isAcceptableOrUnknown(data['sound']!, _soundMeta),
      );
    } else if (isInserting) {
      context.missing(_soundMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScheduledAlarmEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduledAlarmEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      ruleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rule_id'],
      )!,
      scheduledAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_at_utc'],
      )!,
      sourceTimeZone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_time_zone'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      sound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound'],
      )!,
    );
  }

  @override
  $ScheduledAlarmEntriesTable createAlias(String alias) {
    return $ScheduledAlarmEntriesTable(attachedDatabase, alias);
  }
}

class ScheduledAlarmEntry extends DataClass
    implements Insertable<ScheduledAlarmEntry> {
  final String id;
  final String eventId;
  final String ruleId;
  final int scheduledAtUtc;
  final String sourceTimeZone;
  final String label;
  final String sound;
  const ScheduledAlarmEntry({
    required this.id,
    required this.eventId,
    required this.ruleId,
    required this.scheduledAtUtc,
    required this.sourceTimeZone,
    required this.label,
    required this.sound,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['event_id'] = Variable<String>(eventId);
    map['rule_id'] = Variable<String>(ruleId);
    map['scheduled_at_utc'] = Variable<int>(scheduledAtUtc);
    map['source_time_zone'] = Variable<String>(sourceTimeZone);
    map['label'] = Variable<String>(label);
    map['sound'] = Variable<String>(sound);
    return map;
  }

  ScheduledAlarmEntriesCompanion toCompanion(bool nullToAbsent) {
    return ScheduledAlarmEntriesCompanion(
      id: Value(id),
      eventId: Value(eventId),
      ruleId: Value(ruleId),
      scheduledAtUtc: Value(scheduledAtUtc),
      sourceTimeZone: Value(sourceTimeZone),
      label: Value(label),
      sound: Value(sound),
    );
  }

  factory ScheduledAlarmEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduledAlarmEntry(
      id: serializer.fromJson<String>(json['id']),
      eventId: serializer.fromJson<String>(json['eventId']),
      ruleId: serializer.fromJson<String>(json['ruleId']),
      scheduledAtUtc: serializer.fromJson<int>(json['scheduledAtUtc']),
      sourceTimeZone: serializer.fromJson<String>(json['sourceTimeZone']),
      label: serializer.fromJson<String>(json['label']),
      sound: serializer.fromJson<String>(json['sound']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'eventId': serializer.toJson<String>(eventId),
      'ruleId': serializer.toJson<String>(ruleId),
      'scheduledAtUtc': serializer.toJson<int>(scheduledAtUtc),
      'sourceTimeZone': serializer.toJson<String>(sourceTimeZone),
      'label': serializer.toJson<String>(label),
      'sound': serializer.toJson<String>(sound),
    };
  }

  ScheduledAlarmEntry copyWith({
    String? id,
    String? eventId,
    String? ruleId,
    int? scheduledAtUtc,
    String? sourceTimeZone,
    String? label,
    String? sound,
  }) => ScheduledAlarmEntry(
    id: id ?? this.id,
    eventId: eventId ?? this.eventId,
    ruleId: ruleId ?? this.ruleId,
    scheduledAtUtc: scheduledAtUtc ?? this.scheduledAtUtc,
    sourceTimeZone: sourceTimeZone ?? this.sourceTimeZone,
    label: label ?? this.label,
    sound: sound ?? this.sound,
  );
  ScheduledAlarmEntry copyWithCompanion(ScheduledAlarmEntriesCompanion data) {
    return ScheduledAlarmEntry(
      id: data.id.present ? data.id.value : this.id,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      ruleId: data.ruleId.present ? data.ruleId.value : this.ruleId,
      scheduledAtUtc: data.scheduledAtUtc.present
          ? data.scheduledAtUtc.value
          : this.scheduledAtUtc,
      sourceTimeZone: data.sourceTimeZone.present
          ? data.sourceTimeZone.value
          : this.sourceTimeZone,
      label: data.label.present ? data.label.value : this.label,
      sound: data.sound.present ? data.sound.value : this.sound,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledAlarmEntry(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('ruleId: $ruleId, ')
          ..write('scheduledAtUtc: $scheduledAtUtc, ')
          ..write('sourceTimeZone: $sourceTimeZone, ')
          ..write('label: $label, ')
          ..write('sound: $sound')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    eventId,
    ruleId,
    scheduledAtUtc,
    sourceTimeZone,
    label,
    sound,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduledAlarmEntry &&
          other.id == this.id &&
          other.eventId == this.eventId &&
          other.ruleId == this.ruleId &&
          other.scheduledAtUtc == this.scheduledAtUtc &&
          other.sourceTimeZone == this.sourceTimeZone &&
          other.label == this.label &&
          other.sound == this.sound);
}

class ScheduledAlarmEntriesCompanion
    extends UpdateCompanion<ScheduledAlarmEntry> {
  final Value<String> id;
  final Value<String> eventId;
  final Value<String> ruleId;
  final Value<int> scheduledAtUtc;
  final Value<String> sourceTimeZone;
  final Value<String> label;
  final Value<String> sound;
  final Value<int> rowid;
  const ScheduledAlarmEntriesCompanion({
    this.id = const Value.absent(),
    this.eventId = const Value.absent(),
    this.ruleId = const Value.absent(),
    this.scheduledAtUtc = const Value.absent(),
    this.sourceTimeZone = const Value.absent(),
    this.label = const Value.absent(),
    this.sound = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScheduledAlarmEntriesCompanion.insert({
    required String id,
    required String eventId,
    required String ruleId,
    required int scheduledAtUtc,
    required String sourceTimeZone,
    required String label,
    required String sound,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       eventId = Value(eventId),
       ruleId = Value(ruleId),
       scheduledAtUtc = Value(scheduledAtUtc),
       sourceTimeZone = Value(sourceTimeZone),
       label = Value(label),
       sound = Value(sound);
  static Insertable<ScheduledAlarmEntry> custom({
    Expression<String>? id,
    Expression<String>? eventId,
    Expression<String>? ruleId,
    Expression<int>? scheduledAtUtc,
    Expression<String>? sourceTimeZone,
    Expression<String>? label,
    Expression<String>? sound,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (eventId != null) 'event_id': eventId,
      if (ruleId != null) 'rule_id': ruleId,
      if (scheduledAtUtc != null) 'scheduled_at_utc': scheduledAtUtc,
      if (sourceTimeZone != null) 'source_time_zone': sourceTimeZone,
      if (label != null) 'label': label,
      if (sound != null) 'sound': sound,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScheduledAlarmEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? eventId,
    Value<String>? ruleId,
    Value<int>? scheduledAtUtc,
    Value<String>? sourceTimeZone,
    Value<String>? label,
    Value<String>? sound,
    Value<int>? rowid,
  }) {
    return ScheduledAlarmEntriesCompanion(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      ruleId: ruleId ?? this.ruleId,
      scheduledAtUtc: scheduledAtUtc ?? this.scheduledAtUtc,
      sourceTimeZone: sourceTimeZone ?? this.sourceTimeZone,
      label: label ?? this.label,
      sound: sound ?? this.sound,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (ruleId.present) {
      map['rule_id'] = Variable<String>(ruleId.value);
    }
    if (scheduledAtUtc.present) {
      map['scheduled_at_utc'] = Variable<int>(scheduledAtUtc.value);
    }
    if (sourceTimeZone.present) {
      map['source_time_zone'] = Variable<String>(sourceTimeZone.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (sound.present) {
      map['sound'] = Variable<String>(sound.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledAlarmEntriesCompanion(')
          ..write('id: $id, ')
          ..write('eventId: $eventId, ')
          ..write('ruleId: $ruleId, ')
          ..write('scheduledAtUtc: $scheduledAtUtc, ')
          ..write('sourceTimeZone: $sourceTimeZone, ')
          ..write('label: $label, ')
          ..write('sound: $sound, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetadataEntriesTable extends SyncMetadataEntries
    with TableInfo<$SyncMetadataEntriesTable, SyncMetadataEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetadataEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastAttemptAtUtcMeta = const VerificationMeta(
    'lastAttemptAtUtc',
  );
  @override
  late final GeneratedColumn<int> lastAttemptAtUtc = GeneratedColumn<int>(
    'last_attempt_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSuccessAtUtcMeta = const VerificationMeta(
    'lastSuccessAtUtc',
  );
  @override
  late final GeneratedColumn<int> lastSuccessAtUtc = GeneratedColumn<int>(
    'last_success_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _succeededMeta = const VerificationMeta(
    'succeeded',
  );
  @override
  late final GeneratedColumn<bool> succeeded = GeneratedColumn<bool>(
    'succeeded',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("succeeded" IN (0, 1))',
    ),
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedMeta = const VerificationMeta('added');
  @override
  late final GeneratedColumn<int> added = GeneratedColumn<int>(
    'added',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changedMeta = const VerificationMeta(
    'changed',
  );
  @override
  late final GeneratedColumn<int> changed = GeneratedColumn<int>(
    'changed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _removedMeta = const VerificationMeta(
    'removed',
  );
  @override
  late final GeneratedColumn<int> removed = GeneratedColumn<int>(
    'removed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledCountMeta = const VerificationMeta(
    'scheduledCount',
  );
  @override
  late final GeneratedColumn<int> scheduledCount = GeneratedColumn<int>(
    'scheduled_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    lastAttemptAtUtc,
    lastSuccessAtUtc,
    succeeded,
    message,
    added,
    changed,
    removed,
    scheduledCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_metadata_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncMetadataEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('last_attempt_at_utc')) {
      context.handle(
        _lastAttemptAtUtcMeta,
        lastAttemptAtUtc.isAcceptableOrUnknown(
          data['last_attempt_at_utc']!,
          _lastAttemptAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastAttemptAtUtcMeta);
    }
    if (data.containsKey('last_success_at_utc')) {
      context.handle(
        _lastSuccessAtUtcMeta,
        lastSuccessAtUtc.isAcceptableOrUnknown(
          data['last_success_at_utc']!,
          _lastSuccessAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('succeeded')) {
      context.handle(
        _succeededMeta,
        succeeded.isAcceptableOrUnknown(data['succeeded']!, _succeededMeta),
      );
    } else if (isInserting) {
      context.missing(_succeededMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('added')) {
      context.handle(
        _addedMeta,
        added.isAcceptableOrUnknown(data['added']!, _addedMeta),
      );
    } else if (isInserting) {
      context.missing(_addedMeta);
    }
    if (data.containsKey('changed')) {
      context.handle(
        _changedMeta,
        changed.isAcceptableOrUnknown(data['changed']!, _changedMeta),
      );
    } else if (isInserting) {
      context.missing(_changedMeta);
    }
    if (data.containsKey('removed')) {
      context.handle(
        _removedMeta,
        removed.isAcceptableOrUnknown(data['removed']!, _removedMeta),
      );
    } else if (isInserting) {
      context.missing(_removedMeta);
    }
    if (data.containsKey('scheduled_count')) {
      context.handle(
        _scheduledCountMeta,
        scheduledCount.isAcceptableOrUnknown(
          data['scheduled_count']!,
          _scheduledCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncMetadataEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetadataEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      lastAttemptAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_attempt_at_utc'],
      )!,
      lastSuccessAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_success_at_utc'],
      ),
      succeeded: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}succeeded'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      added: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added'],
      )!,
      changed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}changed'],
      )!,
      removed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}removed'],
      )!,
      scheduledCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}scheduled_count'],
      )!,
    );
  }

  @override
  $SyncMetadataEntriesTable createAlias(String alias) {
    return $SyncMetadataEntriesTable(attachedDatabase, alias);
  }
}

class SyncMetadataEntry extends DataClass
    implements Insertable<SyncMetadataEntry> {
  final int id;
  final int lastAttemptAtUtc;
  final int? lastSuccessAtUtc;
  final bool succeeded;
  final String message;
  final int added;
  final int changed;
  final int removed;
  final int scheduledCount;
  const SyncMetadataEntry({
    required this.id,
    required this.lastAttemptAtUtc,
    this.lastSuccessAtUtc,
    required this.succeeded,
    required this.message,
    required this.added,
    required this.changed,
    required this.removed,
    required this.scheduledCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['last_attempt_at_utc'] = Variable<int>(lastAttemptAtUtc);
    if (!nullToAbsent || lastSuccessAtUtc != null) {
      map['last_success_at_utc'] = Variable<int>(lastSuccessAtUtc);
    }
    map['succeeded'] = Variable<bool>(succeeded);
    map['message'] = Variable<String>(message);
    map['added'] = Variable<int>(added);
    map['changed'] = Variable<int>(changed);
    map['removed'] = Variable<int>(removed);
    map['scheduled_count'] = Variable<int>(scheduledCount);
    return map;
  }

  SyncMetadataEntriesCompanion toCompanion(bool nullToAbsent) {
    return SyncMetadataEntriesCompanion(
      id: Value(id),
      lastAttemptAtUtc: Value(lastAttemptAtUtc),
      lastSuccessAtUtc: lastSuccessAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSuccessAtUtc),
      succeeded: Value(succeeded),
      message: Value(message),
      added: Value(added),
      changed: Value(changed),
      removed: Value(removed),
      scheduledCount: Value(scheduledCount),
    );
  }

  factory SyncMetadataEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetadataEntry(
      id: serializer.fromJson<int>(json['id']),
      lastAttemptAtUtc: serializer.fromJson<int>(json['lastAttemptAtUtc']),
      lastSuccessAtUtc: serializer.fromJson<int?>(json['lastSuccessAtUtc']),
      succeeded: serializer.fromJson<bool>(json['succeeded']),
      message: serializer.fromJson<String>(json['message']),
      added: serializer.fromJson<int>(json['added']),
      changed: serializer.fromJson<int>(json['changed']),
      removed: serializer.fromJson<int>(json['removed']),
      scheduledCount: serializer.fromJson<int>(json['scheduledCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'lastAttemptAtUtc': serializer.toJson<int>(lastAttemptAtUtc),
      'lastSuccessAtUtc': serializer.toJson<int?>(lastSuccessAtUtc),
      'succeeded': serializer.toJson<bool>(succeeded),
      'message': serializer.toJson<String>(message),
      'added': serializer.toJson<int>(added),
      'changed': serializer.toJson<int>(changed),
      'removed': serializer.toJson<int>(removed),
      'scheduledCount': serializer.toJson<int>(scheduledCount),
    };
  }

  SyncMetadataEntry copyWith({
    int? id,
    int? lastAttemptAtUtc,
    Value<int?> lastSuccessAtUtc = const Value.absent(),
    bool? succeeded,
    String? message,
    int? added,
    int? changed,
    int? removed,
    int? scheduledCount,
  }) => SyncMetadataEntry(
    id: id ?? this.id,
    lastAttemptAtUtc: lastAttemptAtUtc ?? this.lastAttemptAtUtc,
    lastSuccessAtUtc: lastSuccessAtUtc.present
        ? lastSuccessAtUtc.value
        : this.lastSuccessAtUtc,
    succeeded: succeeded ?? this.succeeded,
    message: message ?? this.message,
    added: added ?? this.added,
    changed: changed ?? this.changed,
    removed: removed ?? this.removed,
    scheduledCount: scheduledCount ?? this.scheduledCount,
  );
  SyncMetadataEntry copyWithCompanion(SyncMetadataEntriesCompanion data) {
    return SyncMetadataEntry(
      id: data.id.present ? data.id.value : this.id,
      lastAttemptAtUtc: data.lastAttemptAtUtc.present
          ? data.lastAttemptAtUtc.value
          : this.lastAttemptAtUtc,
      lastSuccessAtUtc: data.lastSuccessAtUtc.present
          ? data.lastSuccessAtUtc.value
          : this.lastSuccessAtUtc,
      succeeded: data.succeeded.present ? data.succeeded.value : this.succeeded,
      message: data.message.present ? data.message.value : this.message,
      added: data.added.present ? data.added.value : this.added,
      changed: data.changed.present ? data.changed.value : this.changed,
      removed: data.removed.present ? data.removed.value : this.removed,
      scheduledCount: data.scheduledCount.present
          ? data.scheduledCount.value
          : this.scheduledCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataEntry(')
          ..write('id: $id, ')
          ..write('lastAttemptAtUtc: $lastAttemptAtUtc, ')
          ..write('lastSuccessAtUtc: $lastSuccessAtUtc, ')
          ..write('succeeded: $succeeded, ')
          ..write('message: $message, ')
          ..write('added: $added, ')
          ..write('changed: $changed, ')
          ..write('removed: $removed, ')
          ..write('scheduledCount: $scheduledCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    lastAttemptAtUtc,
    lastSuccessAtUtc,
    succeeded,
    message,
    added,
    changed,
    removed,
    scheduledCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetadataEntry &&
          other.id == this.id &&
          other.lastAttemptAtUtc == this.lastAttemptAtUtc &&
          other.lastSuccessAtUtc == this.lastSuccessAtUtc &&
          other.succeeded == this.succeeded &&
          other.message == this.message &&
          other.added == this.added &&
          other.changed == this.changed &&
          other.removed == this.removed &&
          other.scheduledCount == this.scheduledCount);
}

class SyncMetadataEntriesCompanion extends UpdateCompanion<SyncMetadataEntry> {
  final Value<int> id;
  final Value<int> lastAttemptAtUtc;
  final Value<int?> lastSuccessAtUtc;
  final Value<bool> succeeded;
  final Value<String> message;
  final Value<int> added;
  final Value<int> changed;
  final Value<int> removed;
  final Value<int> scheduledCount;
  const SyncMetadataEntriesCompanion({
    this.id = const Value.absent(),
    this.lastAttemptAtUtc = const Value.absent(),
    this.lastSuccessAtUtc = const Value.absent(),
    this.succeeded = const Value.absent(),
    this.message = const Value.absent(),
    this.added = const Value.absent(),
    this.changed = const Value.absent(),
    this.removed = const Value.absent(),
    this.scheduledCount = const Value.absent(),
  });
  SyncMetadataEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int lastAttemptAtUtc,
    this.lastSuccessAtUtc = const Value.absent(),
    required bool succeeded,
    required String message,
    required int added,
    required int changed,
    required int removed,
    required int scheduledCount,
  }) : lastAttemptAtUtc = Value(lastAttemptAtUtc),
       succeeded = Value(succeeded),
       message = Value(message),
       added = Value(added),
       changed = Value(changed),
       removed = Value(removed),
       scheduledCount = Value(scheduledCount);
  static Insertable<SyncMetadataEntry> custom({
    Expression<int>? id,
    Expression<int>? lastAttemptAtUtc,
    Expression<int>? lastSuccessAtUtc,
    Expression<bool>? succeeded,
    Expression<String>? message,
    Expression<int>? added,
    Expression<int>? changed,
    Expression<int>? removed,
    Expression<int>? scheduledCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (lastAttemptAtUtc != null) 'last_attempt_at_utc': lastAttemptAtUtc,
      if (lastSuccessAtUtc != null) 'last_success_at_utc': lastSuccessAtUtc,
      if (succeeded != null) 'succeeded': succeeded,
      if (message != null) 'message': message,
      if (added != null) 'added': added,
      if (changed != null) 'changed': changed,
      if (removed != null) 'removed': removed,
      if (scheduledCount != null) 'scheduled_count': scheduledCount,
    });
  }

  SyncMetadataEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? lastAttemptAtUtc,
    Value<int?>? lastSuccessAtUtc,
    Value<bool>? succeeded,
    Value<String>? message,
    Value<int>? added,
    Value<int>? changed,
    Value<int>? removed,
    Value<int>? scheduledCount,
  }) {
    return SyncMetadataEntriesCompanion(
      id: id ?? this.id,
      lastAttemptAtUtc: lastAttemptAtUtc ?? this.lastAttemptAtUtc,
      lastSuccessAtUtc: lastSuccessAtUtc ?? this.lastSuccessAtUtc,
      succeeded: succeeded ?? this.succeeded,
      message: message ?? this.message,
      added: added ?? this.added,
      changed: changed ?? this.changed,
      removed: removed ?? this.removed,
      scheduledCount: scheduledCount ?? this.scheduledCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (lastAttemptAtUtc.present) {
      map['last_attempt_at_utc'] = Variable<int>(lastAttemptAtUtc.value);
    }
    if (lastSuccessAtUtc.present) {
      map['last_success_at_utc'] = Variable<int>(lastSuccessAtUtc.value);
    }
    if (succeeded.present) {
      map['succeeded'] = Variable<bool>(succeeded.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (added.present) {
      map['added'] = Variable<int>(added.value);
    }
    if (changed.present) {
      map['changed'] = Variable<int>(changed.value);
    }
    if (removed.present) {
      map['removed'] = Variable<int>(removed.value);
    }
    if (scheduledCount.present) {
      map['scheduled_count'] = Variable<int>(scheduledCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataEntriesCompanion(')
          ..write('id: $id, ')
          ..write('lastAttemptAtUtc: $lastAttemptAtUtc, ')
          ..write('lastSuccessAtUtc: $lastSuccessAtUtc, ')
          ..write('succeeded: $succeeded, ')
          ..write('message: $message, ')
          ..write('added: $added, ')
          ..write('changed: $changed, ')
          ..write('removed: $removed, ')
          ..write('scheduledCount: $scheduledCount')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SourceEntriesTable sourceEntries = $SourceEntriesTable(this);
  late final $RuleEntriesTable ruleEntries = $RuleEntriesTable(this);
  late final $ImportedEventEntriesTable importedEventEntries =
      $ImportedEventEntriesTable(this);
  late final $ScheduledAlarmEntriesTable scheduledAlarmEntries =
      $ScheduledAlarmEntriesTable(this);
  late final $SyncMetadataEntriesTable syncMetadataEntries =
      $SyncMetadataEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sourceEntries,
    ruleEntries,
    importedEventEntries,
    scheduledAlarmEntries,
    syncMetadataEntries,
  ];
}

typedef $$SourceEntriesTableCreateCompanionBuilder =
    SourceEntriesCompanion Function({
      required String id,
      required String name,
      required String type,
      required String timeZone,
      Value<String?> city,
      Value<String?> country,
      Value<String?> websiteUrl,
      Value<String?> websiteKeyword,
      Value<bool> websiteAutoScanEnabled,
      Value<int> websiteAutoScanHour,
      Value<int> websiteAutoScanMinute,
      Value<String> websiteTimesJson,
      Value<String?> websiteLastScanDateKey,
      Value<double?> latitude,
      Value<double?> longitude,
      required int calculationMethod,
      required String manualAdjustmentsJson,
      Value<int> rowid,
    });
typedef $$SourceEntriesTableUpdateCompanionBuilder =
    SourceEntriesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> type,
      Value<String> timeZone,
      Value<String?> city,
      Value<String?> country,
      Value<String?> websiteUrl,
      Value<String?> websiteKeyword,
      Value<bool> websiteAutoScanEnabled,
      Value<int> websiteAutoScanHour,
      Value<int> websiteAutoScanMinute,
      Value<String> websiteTimesJson,
      Value<String?> websiteLastScanDateKey,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int> calculationMethod,
      Value<String> manualAdjustmentsJson,
      Value<int> rowid,
    });

class $$SourceEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SourceEntriesTable> {
  $$SourceEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteKeyword => $composableBuilder(
    column: $table.websiteKeyword,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get websiteAutoScanEnabled => $composableBuilder(
    column: $table.websiteAutoScanEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get websiteAutoScanHour => $composableBuilder(
    column: $table.websiteAutoScanHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get websiteAutoScanMinute => $composableBuilder(
    column: $table.websiteAutoScanMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteTimesJson => $composableBuilder(
    column: $table.websiteTimesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get websiteLastScanDateKey => $composableBuilder(
    column: $table.websiteLastScanDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calculationMethod => $composableBuilder(
    column: $table.calculationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manualAdjustmentsJson => $composableBuilder(
    column: $table.manualAdjustmentsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SourceEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SourceEntriesTable> {
  $$SourceEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeZone => $composableBuilder(
    column: $table.timeZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteKeyword => $composableBuilder(
    column: $table.websiteKeyword,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get websiteAutoScanEnabled => $composableBuilder(
    column: $table.websiteAutoScanEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get websiteAutoScanHour => $composableBuilder(
    column: $table.websiteAutoScanHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get websiteAutoScanMinute => $composableBuilder(
    column: $table.websiteAutoScanMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteTimesJson => $composableBuilder(
    column: $table.websiteTimesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get websiteLastScanDateKey => $composableBuilder(
    column: $table.websiteLastScanDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calculationMethod => $composableBuilder(
    column: $table.calculationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manualAdjustmentsJson => $composableBuilder(
    column: $table.manualAdjustmentsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SourceEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SourceEntriesTable> {
  $$SourceEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get timeZone =>
      $composableBuilder(column: $table.timeZone, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get websiteUrl => $composableBuilder(
    column: $table.websiteUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteKeyword => $composableBuilder(
    column: $table.websiteKeyword,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get websiteAutoScanEnabled => $composableBuilder(
    column: $table.websiteAutoScanEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get websiteAutoScanHour => $composableBuilder(
    column: $table.websiteAutoScanHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get websiteAutoScanMinute => $composableBuilder(
    column: $table.websiteAutoScanMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteTimesJson => $composableBuilder(
    column: $table.websiteTimesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get websiteLastScanDateKey => $composableBuilder(
    column: $table.websiteLastScanDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<int> get calculationMethod => $composableBuilder(
    column: $table.calculationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manualAdjustmentsJson => $composableBuilder(
    column: $table.manualAdjustmentsJson,
    builder: (column) => column,
  );
}

class $$SourceEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SourceEntriesTable,
          SourceEntry,
          $$SourceEntriesTableFilterComposer,
          $$SourceEntriesTableOrderingComposer,
          $$SourceEntriesTableAnnotationComposer,
          $$SourceEntriesTableCreateCompanionBuilder,
          $$SourceEntriesTableUpdateCompanionBuilder,
          (
            SourceEntry,
            BaseReferences<_$AppDatabase, $SourceEntriesTable, SourceEntry>,
          ),
          SourceEntry,
          PrefetchHooks Function()
        > {
  $$SourceEntriesTableTableManager(_$AppDatabase db, $SourceEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourceEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourceEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourceEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> timeZone = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<String?> websiteKeyword = const Value.absent(),
                Value<bool> websiteAutoScanEnabled = const Value.absent(),
                Value<int> websiteAutoScanHour = const Value.absent(),
                Value<int> websiteAutoScanMinute = const Value.absent(),
                Value<String> websiteTimesJson = const Value.absent(),
                Value<String?> websiteLastScanDateKey = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int> calculationMethod = const Value.absent(),
                Value<String> manualAdjustmentsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SourceEntriesCompanion(
                id: id,
                name: name,
                type: type,
                timeZone: timeZone,
                city: city,
                country: country,
                websiteUrl: websiteUrl,
                websiteKeyword: websiteKeyword,
                websiteAutoScanEnabled: websiteAutoScanEnabled,
                websiteAutoScanHour: websiteAutoScanHour,
                websiteAutoScanMinute: websiteAutoScanMinute,
                websiteTimesJson: websiteTimesJson,
                websiteLastScanDateKey: websiteLastScanDateKey,
                latitude: latitude,
                longitude: longitude,
                calculationMethod: calculationMethod,
                manualAdjustmentsJson: manualAdjustmentsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String type,
                required String timeZone,
                Value<String?> city = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> websiteUrl = const Value.absent(),
                Value<String?> websiteKeyword = const Value.absent(),
                Value<bool> websiteAutoScanEnabled = const Value.absent(),
                Value<int> websiteAutoScanHour = const Value.absent(),
                Value<int> websiteAutoScanMinute = const Value.absent(),
                Value<String> websiteTimesJson = const Value.absent(),
                Value<String?> websiteLastScanDateKey = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                required int calculationMethod,
                required String manualAdjustmentsJson,
                Value<int> rowid = const Value.absent(),
              }) => SourceEntriesCompanion.insert(
                id: id,
                name: name,
                type: type,
                timeZone: timeZone,
                city: city,
                country: country,
                websiteUrl: websiteUrl,
                websiteKeyword: websiteKeyword,
                websiteAutoScanEnabled: websiteAutoScanEnabled,
                websiteAutoScanHour: websiteAutoScanHour,
                websiteAutoScanMinute: websiteAutoScanMinute,
                websiteTimesJson: websiteTimesJson,
                websiteLastScanDateKey: websiteLastScanDateKey,
                latitude: latitude,
                longitude: longitude,
                calculationMethod: calculationMethod,
                manualAdjustmentsJson: manualAdjustmentsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SourceEntriesTable, SourceEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SourceEntriesTable,
                    SourceEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SourceEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SourceEntriesTable,
      SourceEntry,
      $$SourceEntriesTableFilterComposer,
      $$SourceEntriesTableOrderingComposer,
      $$SourceEntriesTableAnnotationComposer,
      $$SourceEntriesTableCreateCompanionBuilder,
      $$SourceEntriesTableUpdateCompanionBuilder,
      (
        SourceEntry,
        BaseReferences<_$AppDatabase, $SourceEntriesTable, SourceEntry>,
      ),
      SourceEntry,
      PrefetchHooks Function()
    >;
typedef $$RuleEntriesTableCreateCompanionBuilder =
    RuleEntriesCompanion Function({
      required String id,
      required String sourceId,
      Value<String?> titleFilter,
      required String daysOfWeekJson,
      Value<int?> nextNEvents,
      required int offsetMinutes,
      Value<int> reminderCount,
      Value<int> reminderIntervalMinutes,
      Value<int> reminderIntervalSeconds,
      required String label,
      required String sound,
      required bool enabled,
      Value<int> rowid,
    });
typedef $$RuleEntriesTableUpdateCompanionBuilder =
    RuleEntriesCompanion Function({
      Value<String> id,
      Value<String> sourceId,
      Value<String?> titleFilter,
      Value<String> daysOfWeekJson,
      Value<int?> nextNEvents,
      Value<int> offsetMinutes,
      Value<int> reminderCount,
      Value<int> reminderIntervalMinutes,
      Value<int> reminderIntervalSeconds,
      Value<String> label,
      Value<String> sound,
      Value<bool> enabled,
      Value<int> rowid,
    });

class $$RuleEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $RuleEntriesTable> {
  $$RuleEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleFilter => $composableBuilder(
    column: $table.titleFilter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get daysOfWeekJson => $composableBuilder(
    column: $table.daysOfWeekJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextNEvents => $composableBuilder(
    column: $table.nextNEvents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderCount => $composableBuilder(
    column: $table.reminderCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderIntervalMinutes => $composableBuilder(
    column: $table.reminderIntervalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderIntervalSeconds => $composableBuilder(
    column: $table.reminderIntervalSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RuleEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $RuleEntriesTable> {
  $$RuleEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleFilter => $composableBuilder(
    column: $table.titleFilter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get daysOfWeekJson => $composableBuilder(
    column: $table.daysOfWeekJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextNEvents => $composableBuilder(
    column: $table.nextNEvents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderCount => $composableBuilder(
    column: $table.reminderCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderIntervalMinutes => $composableBuilder(
    column: $table.reminderIntervalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderIntervalSeconds => $composableBuilder(
    column: $table.reminderIntervalSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RuleEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RuleEntriesTable> {
  $$RuleEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<String> get titleFilter => $composableBuilder(
    column: $table.titleFilter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get daysOfWeekJson => $composableBuilder(
    column: $table.daysOfWeekJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextNEvents => $composableBuilder(
    column: $table.nextNEvents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderCount => $composableBuilder(
    column: $table.reminderCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderIntervalMinutes => $composableBuilder(
    column: $table.reminderIntervalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderIntervalSeconds => $composableBuilder(
    column: $table.reminderIntervalSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get sound =>
      $composableBuilder(column: $table.sound, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);
}

class $$RuleEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RuleEntriesTable,
          RuleEntry,
          $$RuleEntriesTableFilterComposer,
          $$RuleEntriesTableOrderingComposer,
          $$RuleEntriesTableAnnotationComposer,
          $$RuleEntriesTableCreateCompanionBuilder,
          $$RuleEntriesTableUpdateCompanionBuilder,
          (
            RuleEntry,
            BaseReferences<_$AppDatabase, $RuleEntriesTable, RuleEntry>,
          ),
          RuleEntry,
          PrefetchHooks Function()
        > {
  $$RuleEntriesTableTableManager(_$AppDatabase db, $RuleEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RuleEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RuleEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RuleEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sourceId = const Value.absent(),
                Value<String?> titleFilter = const Value.absent(),
                Value<String> daysOfWeekJson = const Value.absent(),
                Value<int?> nextNEvents = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<int> reminderCount = const Value.absent(),
                Value<int> reminderIntervalMinutes = const Value.absent(),
                Value<int> reminderIntervalSeconds = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> sound = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RuleEntriesCompanion(
                id: id,
                sourceId: sourceId,
                titleFilter: titleFilter,
                daysOfWeekJson: daysOfWeekJson,
                nextNEvents: nextNEvents,
                offsetMinutes: offsetMinutes,
                reminderCount: reminderCount,
                reminderIntervalMinutes: reminderIntervalMinutes,
                reminderIntervalSeconds: reminderIntervalSeconds,
                label: label,
                sound: sound,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sourceId,
                Value<String?> titleFilter = const Value.absent(),
                required String daysOfWeekJson,
                Value<int?> nextNEvents = const Value.absent(),
                required int offsetMinutes,
                Value<int> reminderCount = const Value.absent(),
                Value<int> reminderIntervalMinutes = const Value.absent(),
                Value<int> reminderIntervalSeconds = const Value.absent(),
                required String label,
                required String sound,
                required bool enabled,
                Value<int> rowid = const Value.absent(),
              }) => RuleEntriesCompanion.insert(
                id: id,
                sourceId: sourceId,
                titleFilter: titleFilter,
                daysOfWeekJson: daysOfWeekJson,
                nextNEvents: nextNEvents,
                offsetMinutes: offsetMinutes,
                reminderCount: reminderCount,
                reminderIntervalMinutes: reminderIntervalMinutes,
                reminderIntervalSeconds: reminderIntervalSeconds,
                label: label,
                sound: sound,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RuleEntriesTable, RuleEntry>(table),
                  BaseReferences<_$AppDatabase, $RuleEntriesTable, RuleEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RuleEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RuleEntriesTable,
      RuleEntry,
      $$RuleEntriesTableFilterComposer,
      $$RuleEntriesTableOrderingComposer,
      $$RuleEntriesTableAnnotationComposer,
      $$RuleEntriesTableCreateCompanionBuilder,
      $$RuleEntriesTableUpdateCompanionBuilder,
      (RuleEntry, BaseReferences<_$AppDatabase, $RuleEntriesTable, RuleEntry>),
      RuleEntry,
      PrefetchHooks Function()
    >;
typedef $$ImportedEventEntriesTableCreateCompanionBuilder =
    ImportedEventEntriesCompanion Function({
      required String id,
      required String sourceId,
      required String title,
      required int startAtUtc,
      required String sourceTimeZone,
      Value<int> rowid,
    });
typedef $$ImportedEventEntriesTableUpdateCompanionBuilder =
    ImportedEventEntriesCompanion Function({
      Value<String> id,
      Value<String> sourceId,
      Value<String> title,
      Value<int> startAtUtc,
      Value<String> sourceTimeZone,
      Value<int> rowid,
    });

class $$ImportedEventEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ImportedEventEntriesTable> {
  $$ImportedEventEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAtUtc => $composableBuilder(
    column: $table.startAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTimeZone => $composableBuilder(
    column: $table.sourceTimeZone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ImportedEventEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ImportedEventEntriesTable> {
  $$ImportedEventEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAtUtc => $composableBuilder(
    column: $table.startAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTimeZone => $composableBuilder(
    column: $table.sourceTimeZone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImportedEventEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImportedEventEntriesTable> {
  $$ImportedEventEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get startAtUtc => $composableBuilder(
    column: $table.startAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTimeZone => $composableBuilder(
    column: $table.sourceTimeZone,
    builder: (column) => column,
  );
}

class $$ImportedEventEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImportedEventEntriesTable,
          ImportedEventEntry,
          $$ImportedEventEntriesTableFilterComposer,
          $$ImportedEventEntriesTableOrderingComposer,
          $$ImportedEventEntriesTableAnnotationComposer,
          $$ImportedEventEntriesTableCreateCompanionBuilder,
          $$ImportedEventEntriesTableUpdateCompanionBuilder,
          (
            ImportedEventEntry,
            BaseReferences<
              _$AppDatabase,
              $ImportedEventEntriesTable,
              ImportedEventEntry
            >,
          ),
          ImportedEventEntry,
          PrefetchHooks Function()
        > {
  $$ImportedEventEntriesTableTableManager(
    _$AppDatabase db,
    $ImportedEventEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportedEventEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImportedEventEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ImportedEventEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sourceId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> startAtUtc = const Value.absent(),
                Value<String> sourceTimeZone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportedEventEntriesCompanion(
                id: id,
                sourceId: sourceId,
                title: title,
                startAtUtc: startAtUtc,
                sourceTimeZone: sourceTimeZone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sourceId,
                required String title,
                required int startAtUtc,
                required String sourceTimeZone,
                Value<int> rowid = const Value.absent(),
              }) => ImportedEventEntriesCompanion.insert(
                id: id,
                sourceId: sourceId,
                title: title,
                startAtUtc: startAtUtc,
                sourceTimeZone: sourceTimeZone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImportedEventEntriesTable, ImportedEventEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ImportedEventEntriesTable,
                    ImportedEventEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ImportedEventEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImportedEventEntriesTable,
      ImportedEventEntry,
      $$ImportedEventEntriesTableFilterComposer,
      $$ImportedEventEntriesTableOrderingComposer,
      $$ImportedEventEntriesTableAnnotationComposer,
      $$ImportedEventEntriesTableCreateCompanionBuilder,
      $$ImportedEventEntriesTableUpdateCompanionBuilder,
      (
        ImportedEventEntry,
        BaseReferences<
          _$AppDatabase,
          $ImportedEventEntriesTable,
          ImportedEventEntry
        >,
      ),
      ImportedEventEntry,
      PrefetchHooks Function()
    >;
typedef $$ScheduledAlarmEntriesTableCreateCompanionBuilder =
    ScheduledAlarmEntriesCompanion Function({
      required String id,
      required String eventId,
      required String ruleId,
      required int scheduledAtUtc,
      required String sourceTimeZone,
      required String label,
      required String sound,
      Value<int> rowid,
    });
typedef $$ScheduledAlarmEntriesTableUpdateCompanionBuilder =
    ScheduledAlarmEntriesCompanion Function({
      Value<String> id,
      Value<String> eventId,
      Value<String> ruleId,
      Value<int> scheduledAtUtc,
      Value<String> sourceTimeZone,
      Value<String> label,
      Value<String> sound,
      Value<int> rowid,
    });

class $$ScheduledAlarmEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduledAlarmEntriesTable> {
  $$ScheduledAlarmEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruleId => $composableBuilder(
    column: $table.ruleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledAtUtc => $composableBuilder(
    column: $table.scheduledAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceTimeZone => $composableBuilder(
    column: $table.sourceTimeZone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ScheduledAlarmEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduledAlarmEntriesTable> {
  $$ScheduledAlarmEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruleId => $composableBuilder(
    column: $table.ruleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledAtUtc => $composableBuilder(
    column: $table.scheduledAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceTimeZone => $composableBuilder(
    column: $table.sourceTimeZone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ScheduledAlarmEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduledAlarmEntriesTable> {
  $$ScheduledAlarmEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get ruleId =>
      $composableBuilder(column: $table.ruleId, builder: (column) => column);

  GeneratedColumn<int> get scheduledAtUtc => $composableBuilder(
    column: $table.scheduledAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceTimeZone => $composableBuilder(
    column: $table.sourceTimeZone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get sound =>
      $composableBuilder(column: $table.sound, builder: (column) => column);
}

class $$ScheduledAlarmEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduledAlarmEntriesTable,
          ScheduledAlarmEntry,
          $$ScheduledAlarmEntriesTableFilterComposer,
          $$ScheduledAlarmEntriesTableOrderingComposer,
          $$ScheduledAlarmEntriesTableAnnotationComposer,
          $$ScheduledAlarmEntriesTableCreateCompanionBuilder,
          $$ScheduledAlarmEntriesTableUpdateCompanionBuilder,
          (
            ScheduledAlarmEntry,
            BaseReferences<
              _$AppDatabase,
              $ScheduledAlarmEntriesTable,
              ScheduledAlarmEntry
            >,
          ),
          ScheduledAlarmEntry,
          PrefetchHooks Function()
        > {
  $$ScheduledAlarmEntriesTableTableManager(
    _$AppDatabase db,
    $ScheduledAlarmEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduledAlarmEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ScheduledAlarmEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ScheduledAlarmEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<String> ruleId = const Value.absent(),
                Value<int> scheduledAtUtc = const Value.absent(),
                Value<String> sourceTimeZone = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> sound = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduledAlarmEntriesCompanion(
                id: id,
                eventId: eventId,
                ruleId: ruleId,
                scheduledAtUtc: scheduledAtUtc,
                sourceTimeZone: sourceTimeZone,
                label: label,
                sound: sound,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String eventId,
                required String ruleId,
                required int scheduledAtUtc,
                required String sourceTimeZone,
                required String label,
                required String sound,
                Value<int> rowid = const Value.absent(),
              }) => ScheduledAlarmEntriesCompanion.insert(
                id: id,
                eventId: eventId,
                ruleId: ruleId,
                scheduledAtUtc: scheduledAtUtc,
                sourceTimeZone: sourceTimeZone,
                label: label,
                sound: sound,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ScheduledAlarmEntriesTable, ScheduledAlarmEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ScheduledAlarmEntriesTable,
                    ScheduledAlarmEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ScheduledAlarmEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduledAlarmEntriesTable,
      ScheduledAlarmEntry,
      $$ScheduledAlarmEntriesTableFilterComposer,
      $$ScheduledAlarmEntriesTableOrderingComposer,
      $$ScheduledAlarmEntriesTableAnnotationComposer,
      $$ScheduledAlarmEntriesTableCreateCompanionBuilder,
      $$ScheduledAlarmEntriesTableUpdateCompanionBuilder,
      (
        ScheduledAlarmEntry,
        BaseReferences<
          _$AppDatabase,
          $ScheduledAlarmEntriesTable,
          ScheduledAlarmEntry
        >,
      ),
      ScheduledAlarmEntry,
      PrefetchHooks Function()
    >;
typedef $$SyncMetadataEntriesTableCreateCompanionBuilder =
    SyncMetadataEntriesCompanion Function({
      Value<int> id,
      required int lastAttemptAtUtc,
      Value<int?> lastSuccessAtUtc,
      required bool succeeded,
      required String message,
      required int added,
      required int changed,
      required int removed,
      required int scheduledCount,
    });
typedef $$SyncMetadataEntriesTableUpdateCompanionBuilder =
    SyncMetadataEntriesCompanion Function({
      Value<int> id,
      Value<int> lastAttemptAtUtc,
      Value<int?> lastSuccessAtUtc,
      Value<bool> succeeded,
      Value<String> message,
      Value<int> added,
      Value<int> changed,
      Value<int> removed,
      Value<int> scheduledCount,
    });

class $$SyncMetadataEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAttemptAtUtc => $composableBuilder(
    column: $table.lastAttemptAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSuccessAtUtc => $composableBuilder(
    column: $table.lastSuccessAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get succeeded => $composableBuilder(
    column: $table.succeeded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get added => $composableBuilder(
    column: $table.added,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get changed => $composableBuilder(
    column: $table.changed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get removed => $composableBuilder(
    column: $table.removed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scheduledCount => $composableBuilder(
    column: $table.scheduledCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncMetadataEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAttemptAtUtc => $composableBuilder(
    column: $table.lastAttemptAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSuccessAtUtc => $composableBuilder(
    column: $table.lastSuccessAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get succeeded => $composableBuilder(
    column: $table.succeeded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get added => $composableBuilder(
    column: $table.added,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get changed => $composableBuilder(
    column: $table.changed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get removed => $composableBuilder(
    column: $table.removed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scheduledCount => $composableBuilder(
    column: $table.scheduledCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncMetadataEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetadataEntriesTable> {
  $$SyncMetadataEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get lastAttemptAtUtc => $composableBuilder(
    column: $table.lastAttemptAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSuccessAtUtc => $composableBuilder(
    column: $table.lastSuccessAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get succeeded =>
      $composableBuilder(column: $table.succeeded, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<int> get added =>
      $composableBuilder(column: $table.added, builder: (column) => column);

  GeneratedColumn<int> get changed =>
      $composableBuilder(column: $table.changed, builder: (column) => column);

  GeneratedColumn<int> get removed =>
      $composableBuilder(column: $table.removed, builder: (column) => column);

  GeneratedColumn<int> get scheduledCount => $composableBuilder(
    column: $table.scheduledCount,
    builder: (column) => column,
  );
}

class $$SyncMetadataEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncMetadataEntriesTable,
          SyncMetadataEntry,
          $$SyncMetadataEntriesTableFilterComposer,
          $$SyncMetadataEntriesTableOrderingComposer,
          $$SyncMetadataEntriesTableAnnotationComposer,
          $$SyncMetadataEntriesTableCreateCompanionBuilder,
          $$SyncMetadataEntriesTableUpdateCompanionBuilder,
          (
            SyncMetadataEntry,
            BaseReferences<
              _$AppDatabase,
              $SyncMetadataEntriesTable,
              SyncMetadataEntry
            >,
          ),
          SyncMetadataEntry,
          PrefetchHooks Function()
        > {
  $$SyncMetadataEntriesTableTableManager(
    _$AppDatabase db,
    $SyncMetadataEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetadataEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetadataEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SyncMetadataEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> lastAttemptAtUtc = const Value.absent(),
                Value<int?> lastSuccessAtUtc = const Value.absent(),
                Value<bool> succeeded = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<int> added = const Value.absent(),
                Value<int> changed = const Value.absent(),
                Value<int> removed = const Value.absent(),
                Value<int> scheduledCount = const Value.absent(),
              }) => SyncMetadataEntriesCompanion(
                id: id,
                lastAttemptAtUtc: lastAttemptAtUtc,
                lastSuccessAtUtc: lastSuccessAtUtc,
                succeeded: succeeded,
                message: message,
                added: added,
                changed: changed,
                removed: removed,
                scheduledCount: scheduledCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int lastAttemptAtUtc,
                Value<int?> lastSuccessAtUtc = const Value.absent(),
                required bool succeeded,
                required String message,
                required int added,
                required int changed,
                required int removed,
                required int scheduledCount,
              }) => SyncMetadataEntriesCompanion.insert(
                id: id,
                lastAttemptAtUtc: lastAttemptAtUtc,
                lastSuccessAtUtc: lastSuccessAtUtc,
                succeeded: succeeded,
                message: message,
                added: added,
                changed: changed,
                removed: removed,
                scheduledCount: scheduledCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncMetadataEntriesTable, SyncMetadataEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncMetadataEntriesTable,
                    SyncMetadataEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncMetadataEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncMetadataEntriesTable,
      SyncMetadataEntry,
      $$SyncMetadataEntriesTableFilterComposer,
      $$SyncMetadataEntriesTableOrderingComposer,
      $$SyncMetadataEntriesTableAnnotationComposer,
      $$SyncMetadataEntriesTableCreateCompanionBuilder,
      $$SyncMetadataEntriesTableUpdateCompanionBuilder,
      (
        SyncMetadataEntry,
        BaseReferences<
          _$AppDatabase,
          $SyncMetadataEntriesTable,
          SyncMetadataEntry
        >,
      ),
      SyncMetadataEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SourceEntriesTableTableManager get sourceEntries =>
      $$SourceEntriesTableTableManager(_db, _db.sourceEntries);
  $$RuleEntriesTableTableManager get ruleEntries =>
      $$RuleEntriesTableTableManager(_db, _db.ruleEntries);
  $$ImportedEventEntriesTableTableManager get importedEventEntries =>
      $$ImportedEventEntriesTableTableManager(_db, _db.importedEventEntries);
  $$ScheduledAlarmEntriesTableTableManager get scheduledAlarmEntries =>
      $$ScheduledAlarmEntriesTableTableManager(_db, _db.scheduledAlarmEntries);
  $$SyncMetadataEntriesTableTableManager get syncMetadataEntries =>
      $$SyncMetadataEntriesTableTableManager(_db, _db.syncMetadataEntries);
}
