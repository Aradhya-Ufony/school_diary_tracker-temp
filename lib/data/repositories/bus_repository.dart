import '../models/bus_model.dart';

/// Repository for Bus Management.
///
/// Currently backed by in-memory mock data (`_mockBuses` and mock lookup lists).
/// Replace each method with real `ApiClient` calls when the backend endpoints
/// are available.
class BusRepository {
  // TODO(api): Remove mock bus list when GET/POST/PUT bus APIs are wired.
  final List<BusModel> _mockBuses = [
    const BusModel(
      id: 'bus_1',
      vehicleName: 'BUS - 101',
      registrationNumber: 'CH 48291',
      vehicleType: 'School Bus',
      seatCapacity: 50,
      speedLimit: 50,
      trackerDeviceId: 'dev_1',
      schoolOwnVehicle: true,
      cctv: true,
      busBranding: false,
      engineNumber: 'K24A43892014',
      modelNameAndNumber: 'Tata Starbus Ultra',
      makeYear: 2026,
      chassisNumber: '1HGCM82633A04981',
      fuelTypeId: 'fuel_diesel',
      driverId: 'drv_1',
      caretakerId: 'ct_1',
      childSafetyCheckTimerMinutes: 10,
      depotGeofenceRadiusMeters: 100,
      depotNameOrAddress: 'South Campus Terminal, Bay 4',
      depotLatitude: 18.5204,
      depotLongitude: 73.8567,
    ),
    const BusModel(
      id: 'bus_2',
      vehicleName: 'BUS - 102',
      registrationNumber: 'CH 48292',
      vehicleType: 'School Bus',
      seatCapacity: 42,
      speedLimit: 50,
      trackerDeviceId: 'dev_2',
      schoolOwnVehicle: true,
      cctv: false,
      busBranding: true,
      engineNumber: 'M98B11223344',
      modelNameAndNumber: 'Ashok Leyland Sunshine',
      makeYear: 2024,
      chassisNumber: '2T1BURHE0JC012345',
      fuelTypeId: 'fuel_cng',
      driverId: 'drv_2',
      caretakerId: 'ct_2',
      childSafetyCheckTimerMinutes: 10,
      depotGeofenceRadiusMeters: 150,
    ),
    const BusModel(
      id: 'bus_3',
      vehicleName: 'VAN - 204',
      registrationNumber: 'CH 51904',
      vehicleType: 'Mini Bus',
      seatCapacity: 24,
      speedLimit: 45,
      trackerDeviceId: 'dev_3',
      schoolOwnVehicle: false,
      cctv: true,
      busBranding: false,
      engineNumber: 'F12C77665544',
      makeYear: 2025,
      chassisNumber: '3FA6P0H78JR209876',
      fuelTypeId: 'fuel_diesel',
      driverId: 'drv_3',
      caretakerId: 'ct_1',
      childSafetyCheckTimerMinutes: 10,
      depotGeofenceRadiusMeters: 100,
    ),
  ];

  // TODO(api): Replace with GET tracker devices API.
  Future<List<BusLookupOption>> getTrackerDevices() async {
    return const [
      BusLookupOption(id: 'dev_1', name: 'Dummy device'),
      BusLookupOption(id: 'dev_2', name: 'GPS-TRK-002'),
      BusLookupOption(id: 'dev_3', name: 'GPS-TRK-003'),
    ];
  }

  // TODO(api): Replace with GET fuel types API.
  Future<List<BusLookupOption>> getFuelTypes() async {
    return const [
      BusLookupOption(id: 'fuel_diesel', name: 'Diesel'),
      BusLookupOption(id: 'fuel_petrol', name: 'Petrol'),
      BusLookupOption(id: 'fuel_cng', name: 'CNG'),
      BusLookupOption(id: 'fuel_electric', name: 'Electric'),
    ];
  }

  // TODO(api): Replace with GET drivers API.
  Future<List<BusLookupOption>> getDrivers() async {
    return const [
      BusLookupOption(id: 'drv_1', name: 'Austin Colleny'),
      BusLookupOption(id: 'drv_2', name: 'Rajesh Sharma'),
      BusLookupOption(id: 'drv_3', name: 'Vikram Singh'),
    ];
  }

  // TODO(api): Replace with GET caretakers API.
  Future<List<BusLookupOption>> getCaretakers() async {
    return const [
      BusLookupOption(id: 'ct_1', name: 'Harlan Morrison'),
      BusLookupOption(id: 'ct_2', name: 'Sunita Devi'),
      BusLookupOption(id: 'ct_3', name: 'Meena Kumari'),
    ];
  }

  // TODO(api): Replace with GET secondary caretakers API.
  Future<List<BusLookupOption>> getSecondaryCaretakers() async {
    return const [
      BusLookupOption(id: 'ct_1', name: 'Harlan Morrison'),
      BusLookupOption(id: 'ct_2', name: 'Sunita Devi'),
      BusLookupOption(id: 'ct_3', name: 'Meena Kumari'),
    ];
  }

  // TODO(api): Replace with GET buses API.
  Future<List<BusModel>> getBuses() async {
    return List.unmodifiable(_mockBuses);
  }

  // TODO(api): Replace with POST bus API.
  Future<BusModel> addBus(BusModel bus) async {
    final created = bus.copyWith(
      id: 'bus_${DateTime.now().millisecondsSinceEpoch}',
    );
    _mockBuses.add(created);
    return created;
  }

  // TODO(api): Replace with PUT/PATCH bus API.
  Future<BusModel> updateBus(BusModel bus) async {
    final index = _mockBuses.indexWhere((b) => b.id == bus.id);
    if (index != -1) {
      _mockBuses[index] = bus;
    }
    return bus;
  }

  // TODO(api): Handle automatically on backend when disabling staff.
  Future<void> unassignStaffFromBuses(String staffId) async {
    for (var i = 0; i < _mockBuses.length; i++) {
      final b = _mockBuses[i];
      if (b.driverId == staffId ||
          b.caretakerId == staffId ||
          b.secondaryCaretakerId == staffId) {
        _mockBuses[i] = b.clearStaffAssignment(staffId);
      }
    }
  }
}
