/// Helper to format a [DateTime] as ISO date string (`YYYY-MM-DD`).
String? _formatIsoDate(DateTime? date) {
  if (date == null) return null;
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

DateTime? _parseDate(dynamic raw) {
  if (raw == null) return null;
  final text = raw.toString().trim();
  if (text.isEmpty) return null;
  return DateTime.tryParse(text);
}

int? _parseInt(dynamic raw) {
  if (raw == null) return null;
  if (raw is int) return raw;
  if (raw is num) return raw.toInt();
  return int.tryParse(raw.toString().trim());
}

double? _parseDouble(dynamic raw) {
  if (raw == null) return null;
  if (raw is double) return raw;
  if (raw is num) return raw.toDouble();
  return double.tryParse(raw.toString().trim());
}

String? _parseNullableString(dynamic raw) {
  if (raw == null) return null;
  final s = raw.toString().trim();
  return s.isEmpty ? null : s;
}

/// Minimal bus item returned by `GET bus`.
class BusSummary {
  final String id;
  final String name;
  final String regNumber;
  final bool isAssignedToRoute;

  const BusSummary({
    required this.id,
    required this.name,
    required this.regNumber,
    this.isAssignedToRoute = false,
  });

  factory BusSummary.fromJson(Map<String, dynamic> json) {
    return BusSummary(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? json['vehicleName'] ?? '').toString(),
      regNumber:
          (json['regNumber'] ?? json['registrationNumber'] ?? '').toString(),
      isAssignedToRoute: json['isAssignedToRoute'] as bool? ?? false,
    );
  }
}

/// Represents a selectable dropdown option returned from `GET bus/lookups`.
class BusLookupOption {
  final String id;
  final String name;

  const BusLookupOption({
    required this.id,
    required this.name,
  });

  factory BusLookupOption.fromJson(Map<String, dynamic> json) {
    return BusLookupOption(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
    );
  }
}

/// Combined lookup response returned by `GET bus/lookups`.
class BusLookups {
  final List<BusLookupOption> trackerDevices;
  final List<BusLookupOption> fuelTypes;

  const BusLookups({
    this.trackerDevices = const [],
    this.fuelTypes = const [],
  });

  factory BusLookups.fromJson(Map<String, dynamic> json) {
    final devices = (json['trackerDevices'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(BusLookupOption.fromJson)
        .toList();
    final fuels = (json['fuelTypes'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(BusLookupOption.fromJson)
        .toList();
    return BusLookups(
      trackerDevices: devices,
      fuelTypes: fuels,
    );
  }
}

/// Optional fuel expense entry attached to a bus.
class FuelExpenseEntry {
  final String id;
  final DateTime expenseDate;
  final String? billNo;
  final String currentReading;
  final double quantityInLitres;
  final double ratePerLitre;
  final String? remarks;

  const FuelExpenseEntry({
    required this.id,
    required this.expenseDate,
    this.billNo,
    required this.currentReading,
    required this.quantityInLitres,
    required this.ratePerLitre,
    this.remarks,
  });

  factory FuelExpenseEntry.fromJson(Map<String, dynamic> json) {
    return FuelExpenseEntry(
      id: (json['id'] ?? '').toString(),
      expenseDate: _parseDate(json['expenseDate']) ?? DateTime.now(),
      billNo: _parseNullableString(json['billNo']),
      currentReading: (json['currentReading'] ?? '').toString(),
      quantityInLitres: _parseDouble(json['quantityInLitres']) ?? 0,
      ratePerLitre: _parseDouble(json['ratePerLitre']) ?? 0,
      remarks: _parseNullableString(json['remarks']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty && !id.startsWith('fuel_')) 'id': id,
      'expenseDate': _formatIsoDate(expenseDate),
      'billNo': billNo,
      'currentReading': currentReading,
      'quantityInLitres': quantityInLitres,
      'ratePerLitre': ratePerLitre,
      'remarks': remarks,
    };
  }
}

/// Optional document attachment metadata for a bus.
class BusDocumentEntry {
  final String id;
  final String fileName;
  final String? fileUrl;
  final String? fileBase64;

  const BusDocumentEntry({
    required this.id,
    required this.fileName,
    this.fileUrl,
    this.fileBase64,
  });

  factory BusDocumentEntry.fromJson(Map<String, dynamic> json) {
    return BusDocumentEntry(
      id: (json['id'] ?? '').toString(),
      fileName: (json['fileName'] ?? '').toString(),
      fileUrl: _parseNullableString(json['fileUrl']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty && !id.startsWith('doc_')) 'id': id,
      'fileName': fileName,
      if (fileUrl != null) 'fileUrl': fileUrl,
      if (fileBase64 != null) 'fileBase64': fileBase64,
    };
  }
}

/// Full data model for a school bus in the Bus Management module.
class BusModel {
  final String id;

  // Settings
  final String vehicleName;
  final String registrationNumber;
  final String vehicleType;
  final int? seatCapacity;
  final int? speedLimit;
  final String? trackerDeviceId;

  // Additional Info
  final bool schoolOwnVehicle;
  final bool cctv;
  final bool busBranding;
  final String engineNumber;
  final String? modelNameAndNumber;
  final int? makeYear;
  final String chassisNumber;

  final DateTime? insuranceStartDate;
  final DateTime? insuranceEndDate;
  final DateTime? permitStartDate;
  final DateTime? permitEndDate;
  final DateTime? taxStartDate;
  final DateTime? taxEndDate;
  final DateTime? schoolPermitStartDate;
  final DateTime? schoolPermitEndDate;
  final DateTime? fitnessCertificateStartDate;
  final DateTime? fitnessCertificateEndDate;
  final DateTime? emissionStartDate;
  final DateTime? emissionEndDate;
  final DateTime? fireExtinguisherStartDate;
  final DateTime? fireExtinguisherEndDate;
  final DateTime? firstAidBoxStartDate;
  final DateTime? firstAidBoxEndDate;
  final DateTime? nextInspectionDate;

  final String? fuelTypeId;
  final String? driverId;
  final String? caretakerId;
  final String? secondaryCaretakerId;
  final String? odometerReading;

  // Child Safety & Home Depot Settings
  final int? childSafetyCheckTimerMinutes;
  final int? depotGeofenceRadiusMeters;
  final String? depotNameOrAddress;
  final double? depotLatitude;
  final double? depotLongitude;

  // Optional Sections
  final List<FuelExpenseEntry> fuelExpenses;
  final List<BusDocumentEntry> documents;

  const BusModel({
    required this.id,
    required this.vehicleName,
    required this.registrationNumber,
    required this.vehicleType,
    this.seatCapacity,
    this.speedLimit,
    this.trackerDeviceId,
    this.schoolOwnVehicle = false,
    this.cctv = false,
    this.busBranding = false,
    required this.engineNumber,
    this.modelNameAndNumber,
    this.makeYear,
    required this.chassisNumber,
    this.insuranceStartDate,
    this.insuranceEndDate,
    this.permitStartDate,
    this.permitEndDate,
    this.taxStartDate,
    this.taxEndDate,
    this.schoolPermitStartDate,
    this.schoolPermitEndDate,
    this.fitnessCertificateStartDate,
    this.fitnessCertificateEndDate,
    this.emissionStartDate,
    this.emissionEndDate,
    this.fireExtinguisherStartDate,
    this.fireExtinguisherEndDate,
    this.firstAidBoxStartDate,
    this.firstAidBoxEndDate,
    this.nextInspectionDate,
    this.fuelTypeId,
    this.driverId,
    this.caretakerId,
    this.secondaryCaretakerId,
    this.odometerReading,
    this.childSafetyCheckTimerMinutes,
    this.depotGeofenceRadiusMeters,
    this.depotNameOrAddress,
    this.depotLatitude,
    this.depotLongitude,
    this.fuelExpenses = const [],
    this.documents = const [],
  });

  factory BusModel.fromJson(Map<String, dynamic> json) {
    final fuelList = (json['fuelExpenses'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(FuelExpenseEntry.fromJson)
        .toList();
    final docList = (json['documents'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(BusDocumentEntry.fromJson)
        .toList();

    return BusModel(
      id: (json['id'] ?? '').toString(),
      vehicleName: (json['vehicleName'] ?? json['name'] ?? '').toString(),
      registrationNumber:
          (json['registrationNumber'] ?? json['regNumber'] ?? '').toString(),
      vehicleType: (json['vehicleType'] ?? '').toString(),
      seatCapacity: _parseInt(json['seatCapacity']),
      speedLimit: _parseInt(json['speedLimit']),
      trackerDeviceId: _parseNullableString(json['trackerDeviceId']),
      schoolOwnVehicle: json['schoolOwnVehicle'] as bool? ?? false,
      cctv: json['cctv'] as bool? ?? false,
      busBranding: json['busBranding'] as bool? ?? false,
      engineNumber: (json['engineNumber'] ?? '').toString(),
      modelNameAndNumber: _parseNullableString(json['modelNameAndNumber']),
      makeYear: _parseInt(json['makeYear']),
      chassisNumber: (json['chassisNumber'] ?? '').toString(),
      insuranceStartDate: _parseDate(json['insuranceStartDate']),
      insuranceEndDate: _parseDate(json['insuranceEndDate']),
      permitStartDate: _parseDate(json['permitStartDate']),
      permitEndDate: _parseDate(json['permitEndDate']),
      taxStartDate: _parseDate(json['taxStartDate']),
      taxEndDate: _parseDate(json['taxEndDate']),
      schoolPermitStartDate: _parseDate(json['schoolPermitStartDate']),
      schoolPermitEndDate: _parseDate(json['schoolPermitEndDate']),
      fitnessCertificateStartDate:
          _parseDate(json['fitnessCertificateStartDate']),
      fitnessCertificateEndDate: _parseDate(json['fitnessCertificateEndDate']),
      emissionStartDate: _parseDate(json['emissionStartDate']),
      emissionEndDate: _parseDate(json['emissionEndDate']),
      fireExtinguisherStartDate: _parseDate(json['fireExtinguisherStartDate']),
      fireExtinguisherEndDate: _parseDate(json['fireExtinguisherEndDate']),
      firstAidBoxStartDate: _parseDate(json['firstAidBoxStartDate']),
      firstAidBoxEndDate: _parseDate(json['firstAidBoxEndDate']),
      nextInspectionDate: _parseDate(json['nextInspectionDate']),
      fuelTypeId: _parseNullableString(json['fuelTypeId']),
      driverId: _parseNullableString(json['driverId']),
      caretakerId: _parseNullableString(json['caretakerId']),
      secondaryCaretakerId: _parseNullableString(json['secondaryCaretakerId']),
      odometerReading: _parseNullableString(json['odometerReading']),
      childSafetyCheckTimerMinutes:
          _parseInt(json['childSafetyCheckTimerMinutes']),
      depotGeofenceRadiusMeters: _parseInt(json['depotGeofenceRadiusMeters']),
      depotNameOrAddress: _parseNullableString(json['depotNameOrAddress']),
      depotLatitude: _parseDouble(json['depotLatitude']),
      depotLongitude: _parseDouble(json['depotLongitude']),
      fuelExpenses: fuelList,
      documents: docList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'vehicleName': vehicleName,
      'registrationNumber': registrationNumber,
      'vehicleType': vehicleType,
      'seatCapacity': seatCapacity,
      'speedLimit': speedLimit,
      'trackerDeviceId': trackerDeviceId,
      'schoolOwnVehicle': schoolOwnVehicle,
      'cctv': cctv,
      'busBranding': busBranding,
      'engineNumber': engineNumber,
      'modelNameAndNumber': modelNameAndNumber,
      'makeYear': makeYear,
      'chassisNumber': chassisNumber,
      'insuranceStartDate': _formatIsoDate(insuranceStartDate),
      'insuranceEndDate': _formatIsoDate(insuranceEndDate),
      'permitStartDate': _formatIsoDate(permitStartDate),
      'permitEndDate': _formatIsoDate(permitEndDate),
      'taxStartDate': _formatIsoDate(taxStartDate),
      'taxEndDate': _formatIsoDate(taxEndDate),
      'schoolPermitStartDate': _formatIsoDate(schoolPermitStartDate),
      'schoolPermitEndDate': _formatIsoDate(schoolPermitEndDate),
      'fitnessCertificateStartDate':
          _formatIsoDate(fitnessCertificateStartDate),
      'fitnessCertificateEndDate': _formatIsoDate(fitnessCertificateEndDate),
      'emissionStartDate': _formatIsoDate(emissionStartDate),
      'emissionEndDate': _formatIsoDate(emissionEndDate),
      'fireExtinguisherStartDate': _formatIsoDate(fireExtinguisherStartDate),
      'fireExtinguisherEndDate': _formatIsoDate(fireExtinguisherEndDate),
      'firstAidBoxStartDate': _formatIsoDate(firstAidBoxStartDate),
      'firstAidBoxEndDate': _formatIsoDate(firstAidBoxEndDate),
      'nextInspectionDate': _formatIsoDate(nextInspectionDate),
      'fuelTypeId': fuelTypeId,
      'driverId': driverId,
      'caretakerId': caretakerId,
      'secondaryCaretakerId': secondaryCaretakerId,
      'odometerReading': odometerReading,
      'childSafetyCheckTimerMinutes': childSafetyCheckTimerMinutes,
      'depotGeofenceRadiusMeters': depotGeofenceRadiusMeters,
      'depotNameOrAddress': depotNameOrAddress,
      'depotLatitude': depotLatitude,
      'depotLongitude': depotLongitude,
      'fuelExpenses': fuelExpenses.map((e) => e.toJson()).toList(),
      'documents': documents.map((d) => d.toJson()).toList(),
    };
  }

  BusModel copyWith({
    String? id,
    String? vehicleName,
    String? registrationNumber,
    String? vehicleType,
    int? seatCapacity,
    int? speedLimit,
    String? trackerDeviceId,
    bool? schoolOwnVehicle,
    bool? cctv,
    bool? busBranding,
    String? engineNumber,
    String? modelNameAndNumber,
    int? makeYear,
    String? chassisNumber,
    DateTime? insuranceStartDate,
    DateTime? insuranceEndDate,
    DateTime? permitStartDate,
    DateTime? permitEndDate,
    DateTime? taxStartDate,
    DateTime? taxEndDate,
    DateTime? schoolPermitStartDate,
    DateTime? schoolPermitEndDate,
    DateTime? fitnessCertificateStartDate,
    DateTime? fitnessCertificateEndDate,
    DateTime? emissionStartDate,
    DateTime? emissionEndDate,
    DateTime? fireExtinguisherStartDate,
    DateTime? fireExtinguisherEndDate,
    DateTime? firstAidBoxStartDate,
    DateTime? firstAidBoxEndDate,
    DateTime? nextInspectionDate,
    String? fuelTypeId,
    String? driverId,
    String? caretakerId,
    String? secondaryCaretakerId,
    String? odometerReading,
    int? childSafetyCheckTimerMinutes,
    int? depotGeofenceRadiusMeters,
    String? depotNameOrAddress,
    double? depotLatitude,
    double? depotLongitude,
    List<FuelExpenseEntry>? fuelExpenses,
    List<BusDocumentEntry>? documents,
  }) {
    return BusModel(
      id: id ?? this.id,
      vehicleName: vehicleName ?? this.vehicleName,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      vehicleType: vehicleType ?? this.vehicleType,
      seatCapacity: seatCapacity ?? this.seatCapacity,
      speedLimit: speedLimit ?? this.speedLimit,
      trackerDeviceId: trackerDeviceId ?? this.trackerDeviceId,
      schoolOwnVehicle: schoolOwnVehicle ?? this.schoolOwnVehicle,
      cctv: cctv ?? this.cctv,
      busBranding: busBranding ?? this.busBranding,
      engineNumber: engineNumber ?? this.engineNumber,
      modelNameAndNumber: modelNameAndNumber ?? this.modelNameAndNumber,
      makeYear: makeYear ?? this.makeYear,
      chassisNumber: chassisNumber ?? this.chassisNumber,
      insuranceStartDate: insuranceStartDate ?? this.insuranceStartDate,
      insuranceEndDate: insuranceEndDate ?? this.insuranceEndDate,
      permitStartDate: permitStartDate ?? this.permitStartDate,
      permitEndDate: permitEndDate ?? this.permitEndDate,
      taxStartDate: taxStartDate ?? this.taxStartDate,
      taxEndDate: taxEndDate ?? this.taxEndDate,
      schoolPermitStartDate:
          schoolPermitStartDate ?? this.schoolPermitStartDate,
      schoolPermitEndDate: schoolPermitEndDate ?? this.schoolPermitEndDate,
      fitnessCertificateStartDate:
          fitnessCertificateStartDate ?? this.fitnessCertificateStartDate,
      fitnessCertificateEndDate:
          fitnessCertificateEndDate ?? this.fitnessCertificateEndDate,
      emissionStartDate: emissionStartDate ?? this.emissionStartDate,
      emissionEndDate: emissionEndDate ?? this.emissionEndDate,
      fireExtinguisherStartDate:
          fireExtinguisherStartDate ?? this.fireExtinguisherStartDate,
      fireExtinguisherEndDate:
          fireExtinguisherEndDate ?? this.fireExtinguisherEndDate,
      firstAidBoxStartDate: firstAidBoxStartDate ?? this.firstAidBoxStartDate,
      firstAidBoxEndDate: firstAidBoxEndDate ?? this.firstAidBoxEndDate,
      nextInspectionDate: nextInspectionDate ?? this.nextInspectionDate,
      fuelTypeId: fuelTypeId ?? this.fuelTypeId,
      driverId: driverId ?? this.driverId,
      caretakerId: caretakerId ?? this.caretakerId,
      secondaryCaretakerId: secondaryCaretakerId ?? this.secondaryCaretakerId,
      odometerReading: odometerReading ?? this.odometerReading,
      childSafetyCheckTimerMinutes:
          childSafetyCheckTimerMinutes ?? this.childSafetyCheckTimerMinutes,
      depotGeofenceRadiusMeters:
          depotGeofenceRadiusMeters ?? this.depotGeofenceRadiusMeters,
      depotNameOrAddress: depotNameOrAddress ?? this.depotNameOrAddress,
      depotLatitude: depotLatitude ?? this.depotLatitude,
      depotLongitude: depotLongitude ?? this.depotLongitude,
      fuelExpenses: fuelExpenses ?? this.fuelExpenses,
      documents: documents ?? this.documents,
    );
  }
}
