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

int _parseInt(dynamic raw, {int fallback = 0}) {
  if (raw == null) return fallback;
  if (raw is int) return raw;
  if (raw is num) return raw.toInt();
  return int.tryParse(raw.toString().trim()) ?? fallback;
}

String? _parseNullableString(dynamic raw) {
  if (raw == null) return null;
  final s = raw.toString().trim();
  return s.isEmpty ? null : s;
}

enum StaffRole { driver, caretaker }

extension StaffRoleX on StaffRole {
  String get label => switch (this) {
        StaffRole.driver => 'Driver',
        StaffRole.caretaker => 'Caretaker',
      };

  String get apiValue => switch (this) {
        StaffRole.driver => 'driver',
        StaffRole.caretaker => 'caretaker',
      };

  static StaffRole fromApi(dynamic raw) {
    final normalized = (raw ?? '').toString().trim().toLowerCase();
    return normalized == 'caretaker' ? StaffRole.caretaker : StaffRole.driver;
  }
}

enum StaffDocumentType {
  license,
  fitnessCertificate,
  backgroundVerification,
  aadhar,
  pan,
  residenceProof,
}

extension StaffDocumentTypeX on StaffDocumentType {
  String get label => switch (this) {
        StaffDocumentType.license => 'License',
        StaffDocumentType.fitnessCertificate => 'Fitness Certificate',
        StaffDocumentType.backgroundVerification => 'Background Verification',
        StaffDocumentType.aadhar => 'Aadhar',
        StaffDocumentType.pan => 'PAN',
        StaffDocumentType.residenceProof => 'Residence Proof',
      };

  String get apiValue => switch (this) {
        StaffDocumentType.license => 'license',
        StaffDocumentType.fitnessCertificate => 'fitnessCertificate',
        StaffDocumentType.backgroundVerification => 'backgroundVerification',
        StaffDocumentType.aadhar => 'aadhar',
        StaffDocumentType.pan => 'pan',
        StaffDocumentType.residenceProof => 'residenceProof',
      };

  static StaffDocumentType fromApi(dynamic raw) {
    final value = (raw ?? '').toString().trim().toLowerCase();
    return switch (value) {
      'license' => StaffDocumentType.license,
      'fitnesscertificate' => StaffDocumentType.fitnessCertificate,
      'backgroundverification' => StaffDocumentType.backgroundVerification,
      'aadhar' => StaffDocumentType.aadhar,
      'pan' => StaffDocumentType.pan,
      'residenceproof' => StaffDocumentType.residenceProof,
      _ => StaffDocumentType.residenceProof,
    };
  }

  static List<StaffDocumentType> forRole(StaffRole role) {
    if (role == StaffRole.driver) {
      return StaffDocumentType.values;
    }
    return const [
      StaffDocumentType.backgroundVerification,
      StaffDocumentType.aadhar,
      StaffDocumentType.pan,
      StaffDocumentType.residenceProof,
    ];
  }
}

/// Lightweight staff item returned by `GET staff`.
class StaffSummary {
  final String id;
  final StaffRole role;
  final String fullName;
  final String? phone;
  final bool isActive;
  final String? profileImageUrl;

  const StaffSummary({
    required this.id,
    required this.role,
    required this.fullName,
    this.phone,
    this.isActive = true,
    this.profileImageUrl,
  });

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  factory StaffSummary.fromJson(Map<String, dynamic> json) {
    return StaffSummary(
      id: (json['id'] ?? '').toString(),
      role: StaffRoleX.fromApi(json['role']),
      fullName: (json['fullName'] ?? json['name'] ?? '').toString(),
      phone: _parseNullableString(json['phone']),
      isActive: json['isActive'] as bool? ?? true,
      profileImageUrl: _parseNullableString(json['profileImageUrl']),
    );
  }
}

class StaffDocumentEntry {
  final String id;
  final StaffDocumentType type;
  final String fileName;
  final String? fileUrl;
  final String? fileBase64;

  const StaffDocumentEntry({
    required this.id,
    required this.type,
    required this.fileName,
    this.fileUrl,
    this.fileBase64,
  });

  factory StaffDocumentEntry.fromJson(Map<String, dynamic> json) {
    return StaffDocumentEntry(
      id: (json['id'] ?? '').toString(),
      type: StaffDocumentTypeX.fromApi(json['type']),
      fileName: (json['fileName'] ?? '').toString(),
      fileUrl: _parseNullableString(json['fileUrl']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty && !id.startsWith('doc_')) 'id': id,
      'type': type.apiValue,
      'fileName': fileName,
      if (fileUrl != null) 'fileUrl': fileUrl,
      if (fileBase64 != null) 'fileBase64': fileBase64,
    };
  }
}

class StaffMember {
  final String id;
  final StaffRole role;
  final bool isActive;

  // Identity & Profile
  final String firstName;
  final String? middleName;
  final String? lastName;
  final String? profileImageUrl;
  final String gender;
  final DateTime? dateOfBirth;

  // Address & Nationality
  final String? address;
  final String? city;
  final String? state; // Caretaker
  final String? country; // Caretaker
  final String? zip; // Caretaker
  final String? nationality; // Driver

  // Login & Contact
  final String loginMethod; // 'Email' or 'Phone'
  final String? email;
  final String? phone;
  final String? alternatePhone;

  // Compliance, Verification & License (Driver only)
  final DateTime? fitnessValidTill;
  final bool backgroundVerificationDone;
  final bool cdlClassification;
  final String? cdlEndorsements;
  final DateTime? backgroundCheckDate;
  final DateTime? fingerprintClearanceDate;
  final String? licenseArea;
  final String? internalNo;
  final String? licenseType;
  final String? licenseNumber;
  final DateTime? licenseIssueDate;
  final DateTime? licenseExpiryDate;

  // Employment, Bank & Personal Details
  final DateTime? joiningDate;
  final int experienceYears; // Driver
  final String? employeeCode;
  final String? staffBankName;
  final String? schoolBankName;
  final String? bankAccountNumber;
  final String? ifscCode;
  final String? pfNumber;
  final String? staffCategory;
  final String? biometricId;
  final String? aadharNumber;
  final String? panNumber;
  final String? fatherName;
  final String? husbandName;

  // Documents
  final List<StaffDocumentEntry> documents;

  const StaffMember({
    required this.id,
    required this.role,
    this.isActive = true,
    required this.firstName,
    this.middleName,
    this.lastName,
    this.profileImageUrl,
    this.gender = 'Not Specified',
    this.dateOfBirth,
    this.address,
    this.city,
    this.state,
    this.country,
    this.zip,
    this.nationality,
    this.loginMethod = 'Email',
    this.email,
    this.phone,
    this.alternatePhone,
    this.fitnessValidTill,
    this.backgroundVerificationDone = false,
    this.cdlClassification = false,
    this.cdlEndorsements,
    this.backgroundCheckDate,
    this.fingerprintClearanceDate,
    this.licenseArea,
    this.internalNo,
    this.licenseType,
    this.licenseNumber,
    this.licenseIssueDate,
    this.licenseExpiryDate,
    this.joiningDate,
    this.experienceYears = 0,
    this.employeeCode,
    this.staffBankName,
    this.schoolBankName,
    this.bankAccountNumber,
    this.ifscCode,
    this.pfNumber,
    this.staffCategory,
    this.biometricId,
    this.aadharNumber,
    this.panNumber,
    this.fatherName,
    this.husbandName,
    this.documents = const [],
  });

  String get fullName {
    final parts = [firstName, middleName, lastName]
        .where((p) => p != null && p.trim().isNotEmpty)
        .map((p) => p!.trim())
        .toList();
    return parts.join(' ');
  }

  factory StaffMember.fromJson(Map<String, dynamic> json) {
    final docs = (json['documents'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(StaffDocumentEntry.fromJson)
        .toList();

    return StaffMember(
      id: (json['id'] ?? '').toString(),
      role: StaffRoleX.fromApi(json['role']),
      isActive: json['isActive'] as bool? ?? true,
      firstName: (json['firstName'] ?? '').toString(),
      middleName: _parseNullableString(json['middleName']),
      lastName: _parseNullableString(json['lastName']),
      profileImageUrl: _parseNullableString(json['profileImageUrl']),
      gender: _parseNullableString(json['gender']) ?? kStaffGenders.first,
      dateOfBirth: _parseDate(json['dateOfBirth']),
      address: _parseNullableString(json['address']),
      city: _parseNullableString(json['city']),
      state: _parseNullableString(json['state']),
      country: _parseNullableString(json['country']),
      zip: _parseNullableString(json['zip']),
      nationality: _parseNullableString(json['nationality']),
      loginMethod:
          _parseNullableString(json['loginMethod']) ?? kStaffLoginMethods.first,
      email: _parseNullableString(json['email']),
      phone: _parseNullableString(json['phone']),
      alternatePhone: _parseNullableString(json['alternatePhone']),
      fitnessValidTill: _parseDate(json['fitnessValidTill']),
      backgroundVerificationDone:
          json['backgroundVerificationDone'] as bool? ?? false,
      cdlClassification: json['cdlClassification'] as bool? ?? false,
      cdlEndorsements: _parseNullableString(json['cdlEndorsements']),
      backgroundCheckDate: _parseDate(json['backgroundCheckDate']),
      fingerprintClearanceDate: _parseDate(json['fingerprintClearanceDate']),
      licenseArea: _parseNullableString(json['licenseArea']),
      internalNo: _parseNullableString(json['internalNo']),
      licenseType: _parseNullableString(json['licenseType']),
      licenseNumber: _parseNullableString(json['licenseNumber']),
      licenseIssueDate: _parseDate(json['licenseIssueDate']),
      licenseExpiryDate: _parseDate(json['licenseExpiryDate']),
      joiningDate: _parseDate(json['joiningDate']),
      experienceYears: _parseInt(json['experienceYears']),
      employeeCode: _parseNullableString(json['employeeCode']),
      staffBankName: _parseNullableString(json['staffBankName']),
      schoolBankName: _parseNullableString(json['schoolBankName']),
      bankAccountNumber: _parseNullableString(json['bankAccountNumber']),
      ifscCode: _parseNullableString(json['ifscCode']),
      pfNumber: _parseNullableString(json['pfNumber']),
      staffCategory: _parseNullableString(json['staffCategory']),
      biometricId: _parseNullableString(json['biometricId']),
      aadharNumber: _parseNullableString(json['aadharNumber']),
      panNumber: _parseNullableString(json['panNumber']),
      fatherName: _parseNullableString(json['fatherName']),
      husbandName: _parseNullableString(json['husbandName']),
      documents: docs,
    );
  }

  Map<String, dynamic> toJson({String? password}) {
    return {
      'role': role.apiValue,
      'isActive': isActive,
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      if (profileImageUrl != null) 'profileImageUrl': profileImageUrl,
      'gender': gender,
      'dateOfBirth': _formatIsoDate(dateOfBirth),
      'loginMethod': loginMethod,
      'email': email,
      if (password != null && password.isNotEmpty) 'password': password,
      'phone': phone,
      'alternatePhone': alternatePhone,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'zip': zip,
      'nationality': nationality,
      'fitnessValidTill': _formatIsoDate(fitnessValidTill),
      'backgroundVerificationDone': backgroundVerificationDone,
      'cdlClassification': cdlClassification,
      'cdlEndorsements': cdlEndorsements,
      'backgroundCheckDate': _formatIsoDate(backgroundCheckDate),
      'fingerprintClearanceDate': _formatIsoDate(fingerprintClearanceDate),
      'licenseArea': licenseArea,
      'internalNo': internalNo,
      'licenseType': licenseType,
      'licenseNumber': licenseNumber,
      'licenseIssueDate': _formatIsoDate(licenseIssueDate),
      'licenseExpiryDate': _formatIsoDate(licenseExpiryDate),
      'joiningDate': _formatIsoDate(joiningDate),
      'experienceYears': experienceYears,
      'employeeCode': employeeCode,
      'staffBankName': staffBankName,
      'schoolBankName': schoolBankName,
      'bankAccountNumber': bankAccountNumber,
      'ifscCode': ifscCode,
      'pfNumber': pfNumber,
      'staffCategory': staffCategory,
      'biometricId': biometricId,
      'aadharNumber': aadharNumber,
      'panNumber': panNumber,
      'fatherName': fatherName,
      'husbandName': husbandName,
      'documents': documents.map((d) => d.toJson()).toList(),
    };
  }
}

/// Static bank list matching the web Staff Management module.
const List<String> kStaffBankNames = [
  'SBI',
  'HDFC',
  'ICICI',
  'AXIS Bank',
  'IDBI',
  'BOI',
  'BOM',
  'Yes Bank',
  'Baroda Up Bank',
  'Central Bank of India',
  'Svc Bank',
  'Union Bank of India',
  'Panjab National Bank',
  'Canara Bank',
  'UCO Bank',
  'Bank of Baroda',
  'Federal Bank',
  'South Indian Bank',
  'Indus Bank',
  'Indian Bank',
  'Narmada Jhabua Bank',
];

const List<String> kStaffCategories = [
  'Teacher',
];

const List<String> kStaffGenders = [
  'Not Specified',
  'Male',
  'Female',
];

const List<String> kStaffNationalities = [
  'Indian',
];

const List<String> kStaffLoginMethods = [
  'Email',
  'Phone',
];
