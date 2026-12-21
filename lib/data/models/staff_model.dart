enum StaffRole { driver, caretaker }

extension StaffRoleX on StaffRole {
  String get label => switch (this) {
        StaffRole.driver => 'Driver',
        StaffRole.caretaker => 'Caretaker',
      };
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

class StaffDocumentEntry {
  final String id;
  final StaffDocumentType type;
  final String fileName;
  final String? filePath;

  const StaffDocumentEntry({
    required this.id,
    required this.type,
    required this.fileName,
    this.filePath,
  });
}

class StaffMember {
  final String id;
  final StaffRole role;
  final bool isActive;

  // Identity & Profile
  final String firstName;
  final String? middleName;
  final String? lastName;
  final String? profileImagePath;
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
    this.profileImagePath,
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

  String get initials {
    final first = firstName.trim().isNotEmpty ? firstName.trim()[0] : '';
    final last = (lastName ?? '').trim().isNotEmpty ? lastName!.trim()[0] : '';
    final combined = '$first$last'.toUpperCase();
    return combined.isEmpty ? '?' : combined;
  }

  StaffMember copyWith({
    String? id,
    StaffRole? role,
    bool? isActive,
    String? firstName,
    String? middleName,
    String? lastName,
    String? profileImagePath,
    String? gender,
    DateTime? dateOfBirth,
    String? address,
    String? city,
    String? state,
    String? country,
    String? zip,
    String? nationality,
    String? loginMethod,
    String? email,
    String? phone,
    String? alternatePhone,
    DateTime? fitnessValidTill,
    bool? backgroundVerificationDone,
    bool? cdlClassification,
    String? cdlEndorsements,
    DateTime? backgroundCheckDate,
    DateTime? fingerprintClearanceDate,
    String? licenseArea,
    String? internalNo,
    String? licenseType,
    String? licenseNumber,
    DateTime? licenseIssueDate,
    DateTime? licenseExpiryDate,
    DateTime? joiningDate,
    int? experienceYears,
    String? employeeCode,
    String? staffBankName,
    String? schoolBankName,
    String? bankAccountNumber,
    String? ifscCode,
    String? pfNumber,
    String? staffCategory,
    String? biometricId,
    String? aadharNumber,
    String? panNumber,
    String? fatherName,
    String? husbandName,
    List<StaffDocumentEntry>? documents,
  }) {
    return StaffMember(
      id: id ?? this.id,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      profileImagePath: profileImagePath ?? this.profileImagePath,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      zip: zip ?? this.zip,
      nationality: nationality ?? this.nationality,
      loginMethod: loginMethod ?? this.loginMethod,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      alternatePhone: alternatePhone ?? this.alternatePhone,
      fitnessValidTill: fitnessValidTill ?? this.fitnessValidTill,
      backgroundVerificationDone:
          backgroundVerificationDone ?? this.backgroundVerificationDone,
      cdlClassification: cdlClassification ?? this.cdlClassification,
      cdlEndorsements: cdlEndorsements ?? this.cdlEndorsements,
      backgroundCheckDate: backgroundCheckDate ?? this.backgroundCheckDate,
      fingerprintClearanceDate:
          fingerprintClearanceDate ?? this.fingerprintClearanceDate,
      licenseArea: licenseArea ?? this.licenseArea,
      internalNo: internalNo ?? this.internalNo,
      licenseType: licenseType ?? this.licenseType,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      licenseIssueDate: licenseIssueDate ?? this.licenseIssueDate,
      licenseExpiryDate: licenseExpiryDate ?? this.licenseExpiryDate,
      joiningDate: joiningDate ?? this.joiningDate,
      experienceYears: experienceYears ?? this.experienceYears,
      employeeCode: employeeCode ?? this.employeeCode,
      staffBankName: staffBankName ?? this.staffBankName,
      schoolBankName: schoolBankName ?? this.schoolBankName,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
      ifscCode: ifscCode ?? this.ifscCode,
      pfNumber: pfNumber ?? this.pfNumber,
      staffCategory: staffCategory ?? this.staffCategory,
      biometricId: biometricId ?? this.biometricId,
      aadharNumber: aadharNumber ?? this.aadharNumber,
      panNumber: panNumber ?? this.panNumber,
      fatherName: fatherName ?? this.fatherName,
      husbandName: husbandName ?? this.husbandName,
      documents: documents ?? this.documents,
    );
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
