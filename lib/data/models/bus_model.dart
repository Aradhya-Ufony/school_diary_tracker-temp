/// Represents a selectable dropdown option returned from an API (e.g. tracker
/// devices, fuel types, drivers, caretakers).
class BusLookupOption {
  final String id;
  final String name;

  const BusLookupOption({
    required this.id,
    required this.name,
  });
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
}

/// Optional document attachment metadata for a bus.
class BusDocumentEntry {
  final String id;
  final String fileName;
  final String? filePath;

  const BusDocumentEntry({
    required this.id,
    required this.fileName,
    this.filePath,
  });
}

/// Data model for a school bus in the Bus Management module.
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

  /// Returns a copy with [staffId] cleared from driver, caretaker, and
  /// secondary caretaker assignments.
  BusModel clearStaffAssignment(String staffId) {
    return BusModel(
      id: id,
      vehicleName: vehicleName,
      registrationNumber: registrationNumber,
      vehicleType: vehicleType,
      seatCapacity: seatCapacity,
      speedLimit: speedLimit,
      trackerDeviceId: trackerDeviceId,
      schoolOwnVehicle: schoolOwnVehicle,
      cctv: cctv,
      busBranding: busBranding,
      engineNumber: engineNumber,
      modelNameAndNumber: modelNameAndNumber,
      makeYear: makeYear,
      chassisNumber: chassisNumber,
      insuranceStartDate: insuranceStartDate,
      insuranceEndDate: insuranceEndDate,
      permitStartDate: permitStartDate,
      permitEndDate: permitEndDate,
      taxStartDate: taxStartDate,
      taxEndDate: taxEndDate,
      schoolPermitStartDate: schoolPermitStartDate,
      schoolPermitEndDate: schoolPermitEndDate,
      fitnessCertificateStartDate: fitnessCertificateStartDate,
      fitnessCertificateEndDate: fitnessCertificateEndDate,
      emissionStartDate: emissionStartDate,
      emissionEndDate: emissionEndDate,
      fireExtinguisherStartDate: fireExtinguisherStartDate,
      fireExtinguisherEndDate: fireExtinguisherEndDate,
      firstAidBoxStartDate: firstAidBoxStartDate,
      firstAidBoxEndDate: firstAidBoxEndDate,
      nextInspectionDate: nextInspectionDate,
      fuelTypeId: fuelTypeId,
      driverId: driverId == staffId ? null : driverId,
      caretakerId: caretakerId == staffId ? null : caretakerId,
      secondaryCaretakerId:
          secondaryCaretakerId == staffId ? null : secondaryCaretakerId,
      odometerReading: odometerReading,
      childSafetyCheckTimerMinutes: childSafetyCheckTimerMinutes,
      depotGeofenceRadiusMeters: depotGeofenceRadiusMeters,
      depotNameOrAddress: depotNameOrAddress,
      depotLatitude: depotLatitude,
      depotLongitude: depotLongitude,
      fuelExpenses: fuelExpenses,
      documents: documents,
    );
  }
}
