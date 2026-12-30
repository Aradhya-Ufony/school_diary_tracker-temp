import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../data/models/route_management_model.dart';
import '../../../data/repositories/route_management_repository.dart';

class RouteManagementState {
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final List<RouteManagementSummary> routes;
  final List<RouteSlabOption> slabs;

  const RouteManagementState({
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.routes = const [],
    this.slabs = const [],
  });

  RouteManagementState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    List<RouteManagementSummary>? routes,
    List<RouteSlabOption>? slabs,
  }) {
    return RouteManagementState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      routes: routes ?? this.routes,
      slabs: slabs ?? this.slabs,
    );
  }
}

class RouteManagementViewModel extends StateNotifier<RouteManagementState> {
  final RouteManagementRepository _repository;

  RouteManagementViewModel(this._repository)
      : super(const RouteManagementState()) {
    loadRoutes();
  }

  Future<void> loadRoutes() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final routes = await _repository.getRoutes();
      state = state.copyWith(
        isLoading: false,
        routes: routes,
        slabs: _repository.getSlabs(),
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<RouteManagementDetail> fetchRouteDetails(String routeId) {
    return _repository.getRouteById(routeId);
  }

  Future<bool> saveRoute(
    RouteManagementDetail route, {
    required bool isEdit,
  }) async {
    state = state.copyWith(isSaving: true, errorMessage: null);
    try {
      if (isEdit) {
        await _repository.updateRoute(route);
      } else {
        await _repository.addRoute(route);
      }
      final updated = await _repository.getRoutes();
      state = state.copyWith(isSaving: false, routes: updated);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> performAction({
    required String routeId,
    required RouteActionType action,
    String? startTime,
    String? endTime,
    String? message,
    bool sendSms = false,
  }) async {
    state = state.copyWith(errorMessage: null);
    try {
      await _repository.performAction(
        routeId: routeId,
        action: action,
        startTime: startTime,
        endTime: endTime,
        message: message,
        sendSms: sendSms,
      );
      final updated = await _repository.getRoutes();
      state = state.copyWith(routes: updated);
      return true;
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
      return false;
    }
  }

  Future<List<RouteStudentAssignment>> getAssignedStudents({
    required String routeId,
    required bool isInRoute,
  }) {
    return _repository.getAssignedStudents(
      routeId: routeId,
      isInRoute: isInRoute,
    );
  }

  Future<List<RouteStudentItem>> searchStudents(String query) {
    return _repository.searchStudents(query);
  }

  Future<bool> saveAssignedStudents({
    required String routeId,
    required bool isInRoute,
    required List<RouteStudentAssignment> students,
  }) async {
    state = state.copyWith(isSaving: true, errorMessage: null);
    try {
      await _repository.saveAssignedStudents(
        routeId: routeId,
        isInRoute: isInRoute,
        students: students,
      );
      state = state.copyWith(isSaving: false);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, errorMessage: e.toString());
      return false;
    }
  }
}

final routeManagementViewModelProvider =
    StateNotifierProvider<RouteManagementViewModel, RouteManagementState>(
        (ref) {
  return RouteManagementViewModel(
    ref.watch(routeManagementRepositoryProvider),
  );
});
