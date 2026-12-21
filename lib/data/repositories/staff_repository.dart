import '../models/staff_model.dart';

/// Repository for Staff Management (Drivers & Caretakers).
///
/// Currently backed by in-memory mock data seeded with the same IDs referenced
/// by `BusRepository` so assignments work seamlessly across both modules.
class StaffRepository {
  // TODO(api): Remove mock staff list when backend Staff APIs are wired.
  final List<StaffMember> _mockStaff = [
    StaffMember(
      id: 'drv_1',
      role: StaffRole.driver,
      firstName: 'Austin',
      lastName: 'Colleny',
      gender: 'Male',
      dateOfBirth: DateTime(1985, 5, 14),
      address: 'Sector 18, Main Road',
      city: 'Chandigarh',
      nationality: 'Indian',
      loginMethod: 'Email',
      email: 'austin.colleny@example.com',
      phone: '9876543210',
      backgroundVerificationDone: true,
      cdlClassification: true,
      cdlEndorsements: 'Passenger (P), School Bus (S)',
      licenseNumber: 'CH-1234567890',
      licenseIssueDate: DateTime(2018, 4, 1),
      licenseExpiryDate: DateTime(2028, 3, 31),
      experienceYears: 8,
      joiningDate: DateTime(2020, 6, 15),
    ),
    StaffMember(
      id: 'drv_2',
      role: StaffRole.driver,
      firstName: 'Rajesh',
      lastName: 'Sharma',
      gender: 'Male',
      dateOfBirth: DateTime(1982, 11, 2),
      address: 'Model Town Phase 2',
      city: 'Chandigarh',
      nationality: 'Indian',
      loginMethod: 'Phone',
      email: 'rajesh.sharma@example.com',
      phone: '9876543211',
      licenseNumber: 'CH-0987654321',
      experienceYears: 10,
    ),
    StaffMember(
      id: 'drv_3',
      role: StaffRole.driver,
      firstName: 'Vikram',
      lastName: 'Singh',
      gender: 'Male',
      dateOfBirth: DateTime(1988, 3, 22),
      address: 'Sector 44-B',
      city: 'Chandigarh',
      nationality: 'Indian',
      loginMethod: 'Email',
      email: 'vikram.singh@example.com',
      phone: '9876543212',
      licenseNumber: 'CH-1122334455',
      experienceYears: 6,
    ),
    StaffMember(
      id: 'ct_1',
      role: StaffRole.caretaker,
      firstName: 'Harlan',
      lastName: 'Morrison',
      gender: 'Male',
      dateOfBirth: DateTime(1990, 8, 10),
      address: '21 Green Park Avenue',
      city: 'Chandigarh',
      state: 'Chandigarh',
      country: 'India',
      zip: '160022',
      loginMethod: 'Email',
      email: 'harlan.morrison@example.com',
      phone: '9876500001',
      joiningDate: DateTime(2021, 7, 1),
    ),
    StaffMember(
      id: 'ct_2',
      role: StaffRole.caretaker,
      firstName: 'Sunita',
      lastName: 'Devi',
      gender: 'Female',
      dateOfBirth: DateTime(1987, 1, 19),
      address: 'House 45, Sector 32',
      city: 'Chandigarh',
      state: 'Chandigarh',
      country: 'India',
      zip: '160030',
      loginMethod: 'Phone',
      email: 'sunita.devi@example.com',
      phone: '9876500002',
    ),
    StaffMember(
      id: 'ct_3',
      role: StaffRole.caretaker,
      firstName: 'Meena',
      lastName: 'Kumari',
      gender: 'Female',
      dateOfBirth: DateTime(1992, 9, 5),
      address: '12 Lake View Colony',
      city: 'Mohali',
      state: 'Punjab',
      country: 'India',
      zip: '160055',
      loginMethod: 'Email',
      email: 'meena.kumari@example.com',
      phone: '9876500003',
    ),
  ];

  // TODO(api): Replace with GET staff list API.
  Future<List<StaffMember>> getStaff() async {
    return List.unmodifiable(_mockStaff);
  }

  // TODO(api): Replace with POST driver/caretaker API.
  Future<StaffMember> addStaff(StaffMember member, {String? password}) async {
    final prefix = member.role == StaffRole.driver ? 'drv' : 'ct';
    final created = member.copyWith(
      id: '${prefix}_${DateTime.now().millisecondsSinceEpoch}',
    );
    _mockStaff.add(created);
    return created;
  }

  // TODO(api): Replace with PUT driver/caretaker API.
  Future<StaffMember> updateStaff(StaffMember member) async {
    final index = _mockStaff.indexWhere((s) => s.id == member.id);
    if (index != -1) {
      _mockStaff[index] = member;
    }
    return member;
  }

  // TODO(api): Replace with POST/PATCH disable/enable staff API.
  Future<void> setStaffActiveStatus(String staffId, bool isActive) async {
    final index = _mockStaff.indexWhere((s) => s.id == staffId);
    if (index != -1) {
      _mockStaff[index] = _mockStaff[index].copyWith(isActive: isActive);
    }
  }
}
