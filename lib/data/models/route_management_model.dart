class RouteSlabOption {
  final String id;
  final String label;

  const RouteSlabOption({
    required this.id,
    required this.label,
  });
}

class RouteStopModel {
  final String id;
  final int order;
  final String address;
  final double? latitude;
  final double? longitude;
  final String? placeId;
  final String? slabId;

  const RouteStopModel({
    required this.id,
    required this.order,
    required this.address,
    this.latitude,
    this.longitude,
    this.placeId,
    this.slabId,
  });

  RouteStopModel copyWith({
    String? id,
    int? order,
    String? address,
    double? latitude,
    double? longitude,
    String? placeId,
    String? slabId,
  }) {
    return RouteStopModel(
      id: id ?? this.id,
      order: order ?? this.order,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      placeId: placeId ?? this.placeId,
      slabId: slabId ?? this.slabId,
    );
  }
}

class RouteManagementSummary {
  final String id;
  final String name;
  final String? busId;
  final String? busName;
  final String startTime; // HH:mm
  final String endTime; // HH:mm
  final bool isRunning;

  const RouteManagementSummary({
    required this.id,
    required this.name,
    this.busId,
    this.busName,
    required this.startTime,
    required this.endTime,
    this.isRunning = false,
  });

  RouteManagementSummary copyWith({
    String? name,
    String? busId,
    String? busName,
    String? startTime,
    String? endTime,
    bool? isRunning,
  }) {
    return RouteManagementSummary(
      id: id,
      name: name ?? this.name,
      busId: busId ?? this.busId,
      busName: busName ?? this.busName,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isRunning: isRunning ?? this.isRunning,
    );
  }
}

class RouteManagementDetail {
  final String id;
  final String name;
  final String? vehicleLicenseNumber;
  final String startTime; // HH:mm
  final String endTime; // HH:mm
  final int averageSpeed;
  final String? schoolBusId;
  final String? schoolBusName;
  final bool isRunning;
  final List<RouteStopModel> stops;

  const RouteManagementDetail({
    required this.id,
    required this.name,
    this.vehicleLicenseNumber,
    required this.startTime,
    required this.endTime,
    this.averageSpeed = 25,
    this.schoolBusId,
    this.schoolBusName,
    this.isRunning = false,
    this.stops = const [],
  });

  RouteManagementSummary toSummary() {
    return RouteManagementSummary(
      id: id,
      name: name,
      busId: schoolBusId,
      busName: schoolBusName,
      startTime: startTime,
      endTime: endTime,
      isRunning: isRunning,
    );
  }
}

class RouteStudentItem {
  final String studentId;
  final String name;
  final String className;
  final String? defaultStopId;
  final DateTime? defaultBillingStartDate;

  const RouteStudentItem({
    required this.studentId,
    required this.name,
    required this.className,
    this.defaultStopId,
    this.defaultBillingStartDate,
  });
}

class RouteStudentAssignment {
  final String studentId;
  final String name;
  final String className;
  final String? stopId;
  /// Day indices where `0` = Sunday ... `6` = Saturday.
  final List<int> daysOfWeek;
  final DateTime? billingStartDate;

  const RouteStudentAssignment({
    required this.studentId,
    required this.name,
    required this.className,
    this.stopId,
    this.daysOfWeek = const [1, 2, 3, 4, 5, 6],
    this.billingStartDate,
  });

  RouteStudentAssignment copyWith({
    String? stopId,
    List<int>? daysOfWeek,
    DateTime? billingStartDate,
  }) {
    return RouteStudentAssignment(
      studentId: studentId,
      name: name,
      className: className,
      stopId: stopId ?? this.stopId,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      billingStartDate: billingStartDate ?? this.billingStartDate,
    );
  }
}

enum RouteActionType { start, stop, extend, reschedule, message }
