import '../models/route_management_model.dart';

/// Mock-backed repository for the Route Management & Assign Students UI.
///
/// Replace each method with `ApiClient` calls once the backend endpoints are
/// confirmed.
class RouteManagementRepository {
  // TODO(api): Remove mock slabs when slab lookup API is confirmed.
  static const List<RouteSlabOption> mockSlabs = [
    RouteSlabOption(id: 'slab_1', label: 'Upto 2 miles - Amount: 1000'),
    RouteSlabOption(id: 'slab_2', label: '2 - 5 miles - Amount: 1500'),
    RouteSlabOption(id: 'slab_3', label: '5 - 10 miles - Amount: 2200'),
  ];

  // TODO(api): Remove mock routes when `GET/POST/PUT route` are wired.
  final List<RouteManagementDetail> _mockRoutes = [
    const RouteManagementDetail(
      id: 'route_1',
      name: 'Pimple Saudagar to School (IN)',
      vehicleLicenseNumber: 'CH 48291',
      startTime: '07:00',
      endTime: '07:45',
      averageSpeed: 25,
      schoolBusId: 'bus_1',
      schoolBusName: 'BUS - 101',
      isRunning: true,
      stops: [
        RouteStopModel(
          id: 'stop_1',
          order: 1,
          address: 'Kunal Icon Road, Pimple Saudagar',
          latitude: 18.5913,
          longitude: 73.7916,
          slabId: 'slab_1',
        ),
        RouteStopModel(
          id: 'stop_2',
          order: 2,
          address: 'Roseland Residency Gate',
          latitude: 18.5960,
          longitude: 73.7985,
          slabId: 'slab_2',
        ),
        RouteStopModel(
          id: 'stop_3',
          order: 3,
          address: 'School Main Campus',
          latitude: 18.6042,
          longitude: 73.8120,
          slabId: 'slab_2',
        ),
      ],
    ),
    const RouteManagementDetail(
      id: 'route_2',
      name: 'Wakad West Pickup (IN)',
      vehicleLicenseNumber: 'CH 48292',
      startTime: '06:45',
      endTime: '07:35',
      averageSpeed: 30,
      schoolBusId: 'bus_2',
      schoolBusName: 'BUS - 102',
      isRunning: true,
      stops: [
        RouteStopModel(
          id: 'stop_4',
          order: 1,
          address: 'Datta Mandir Road, Wakad',
          latitude: 18.5987,
          longitude: 73.7623,
          slabId: 'slab_2',
        ),
        RouteStopModel(
          id: 'stop_5',
          order: 2,
          address: 'School Main Campus',
          latitude: 18.6042,
          longitude: 73.8120,
          slabId: 'slab_3',
        ),
      ],
    ),
    const RouteManagementDetail(
      id: 'route_3',
      name: 'Sector 18 Afternoon Drop',
      vehicleLicenseNumber: 'CH 51904',
      startTime: '14:30',
      endTime: '15:20',
      averageSpeed: 25,
      schoolBusId: 'bus_3',
      schoolBusName: 'VAN - 204',
      isRunning: false,
      stops: [
        RouteStopModel(
          id: 'stop_6',
          order: 1,
          address: 'School Main Campus',
          latitude: 18.6042,
          longitude: 73.8120,
        ),
        RouteStopModel(
          id: 'stop_7',
          order: 2,
          address: 'Sector 18 Market Chowk',
          latitude: 18.6150,
          longitude: 73.8211,
        ),
      ],
    ),
  ];

  // TODO(api): Remove mock student directory when search API is wired.
  final List<RouteStudentItem> _mockStudentsDirectory = [
    RouteStudentItem(
      studentId: 'stu_101',
      name: 'Aarav Sharma',
      className: 'JrKG Earth',
      defaultBillingStartDate: DateTime(2026, 6, 1),
    ),
    RouteStudentItem(
      studentId: 'stu_102',
      name: 'Ananya Verma',
      className: 'Grade 3 A',
      defaultBillingStartDate: DateTime(2026, 6, 1),
    ),
    RouteStudentItem(
      studentId: 'stu_103',
      name: 'Xanthe Claire Blaisdell',
      className: 'JrKG Earth',
      defaultBillingStartDate: DateTime(2026, 6, 1),
    ),
    RouteStudentItem(
      studentId: 'stu_104',
      name: 'Rohan Kulkarni',
      className: 'Grade 5 B',
      defaultBillingStartDate: DateTime(2026, 6, 1),
    ),
    RouteStudentItem(
      studentId: 'stu_105',
      name: 'Diya Patel',
      className: 'Grade 2 A',
      defaultBillingStartDate: DateTime(2026, 6, 1),
    ),
    RouteStudentItem(
      studentId: 'stu_106',
      name: 'Kabir Mehta',
      className: 'Grade 7 C',
      defaultBillingStartDate: DateTime(2026, 6, 1),
    ),
  ];

  // TODO(api): Remove mock assignments map (`"<routeId>_in"` / `"<routeId>_out"`).
  final Map<String, List<RouteStudentAssignment>> _mockAssignments = {
    'route_1_in': [
      RouteStudentAssignment(
        studentId: 'stu_101',
        name: 'Aarav Sharma',
        className: 'JrKG Earth',
        stopId: 'stop_1',
        daysOfWeek: const [1, 2, 3, 4, 5, 6],
        billingStartDate: DateTime(2026, 6, 1),
      ),
      RouteStudentAssignment(
        studentId: 'stu_103',
        name: 'Xanthe Claire Blaisdell',
        className: 'JrKG Earth',
        stopId: 'stop_2',
        daysOfWeek: const [1, 2, 3, 4, 5],
        billingStartDate: DateTime(2026, 6, 15),
      ),
    ],
    'route_1_out': [
      RouteStudentAssignment(
        studentId: 'stu_101',
        name: 'Aarav Sharma',
        className: 'JrKG Earth',
        stopId: 'stop_1',
        daysOfWeek: const [1, 2, 3, 4, 5, 6],
        billingStartDate: DateTime(2026, 6, 1),
      ),
    ],
  };

  String _assignmentKey(String routeId, bool isInRoute) =>
      '${routeId}_${isInRoute ? 'in' : 'out'}';

  Future<List<RouteManagementSummary>> getRoutes() async {
    return _mockRoutes.map((r) => r.toSummary()).toList();
  }

  Future<RouteManagementDetail> getRouteById(String routeId) async {
    return _mockRoutes.firstWhere((r) => r.id == routeId);
  }

  Future<RouteManagementDetail> addRoute(RouteManagementDetail route) async {
    final created = RouteManagementDetail(
      id: 'route_${DateTime.now().millisecondsSinceEpoch}',
      name: route.name,
      vehicleLicenseNumber: route.vehicleLicenseNumber,
      startTime: route.startTime,
      endTime: route.endTime,
      averageSpeed: route.averageSpeed,
      schoolBusId: route.schoolBusId,
      schoolBusName: route.schoolBusName,
      isRunning: false,
      stops: route.stops,
    );
    _mockRoutes.add(created);
    return created;
  }

  Future<RouteManagementDetail> updateRoute(RouteManagementDetail route) async {
    final index = _mockRoutes.indexWhere((r) => r.id == route.id);
    if (index != -1) {
      _mockRoutes[index] = route;
    }
    return route;
  }

  Future<List<RouteStudentAssignment>> getAssignedStudents({
    required String routeId,
    required bool isInRoute,
  }) async {
    final list = _mockAssignments[_assignmentKey(routeId, isInRoute)] ?? const [];
    return List<RouteStudentAssignment>.from(list);
  }

  Future<List<RouteStudentItem>> searchStudents(String query) async {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return _mockStudentsDirectory
        .where(
          (s) =>
              s.name.toLowerCase().contains(q) ||
              s.className.toLowerCase().contains(q) ||
              s.studentId.toLowerCase().contains(q),
        )
        .toList();
  }

  Future<void> saveAssignedStudents({
    required String routeId,
    required bool isInRoute,
    required List<RouteStudentAssignment> students,
  }) async {
    _mockAssignments[_assignmentKey(routeId, isInRoute)] =
        List<RouteStudentAssignment>.from(students);
  }

  Future<void> performAction({
    required String routeId,
    required RouteActionType action,
    String? startTime,
    String? endTime,
    String? message,
    bool sendSms = false,
  }) async {
    final index = _mockRoutes.indexWhere((r) => r.id == routeId);
    if (index == -1) return;
    final current = _mockRoutes[index];

    if (action == RouteActionType.message) {
      return;
    }

    final bool newRunning = switch (action) {
      RouteActionType.start => true,
      RouteActionType.stop => false,
      _ => current.isRunning,
    };

    _mockRoutes[index] = RouteManagementDetail(
      id: current.id,
      name: current.name,
      vehicleLicenseNumber: current.vehicleLicenseNumber,
      startTime: startTime ?? current.startTime,
      endTime: endTime ?? current.endTime,
      averageSpeed: current.averageSpeed,
      schoolBusId: current.schoolBusId,
      schoolBusName: current.schoolBusName,
      isRunning: newRunning,
      stops: current.stops,
    );
  }

  List<RouteSlabOption> getSlabs() => mockSlabs;
}
