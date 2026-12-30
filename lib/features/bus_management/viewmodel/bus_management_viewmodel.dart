import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../data/models/bus_model.dart';
import '../../../data/repositories/bus_repository.dart';

class BusManagementState {
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final List<BusSummary> buses;
  final List<BusLookupOption> trackerDevices;
  final List<BusLookupOption> fuelTypes;

  const BusManagementState({
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.buses = const [],
    this.trackerDevices = const [],
    this.fuelTypes = const [],
  });

  BusManagementState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    List<BusSummary>? buses,
    List<BusLookupOption>? trackerDevices,
    List<BusLookupOption>? fuelTypes,
  }) {
    return BusManagementState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      buses: buses ?? this.buses,
      trackerDevices: trackerDevices ?? this.trackerDevices,
      fuelTypes: fuelTypes ?? this.fuelTypes,
    );
  }
}

class BusManagementViewModel extends StateNotifier<BusManagementState> {
  final BusRepository _repository;

  BusManagementViewModel(this._repository) : super(const BusManagementState()) {
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final results = await Future.wait([
        _repository.getBuses(),
        _repository.getLookups(),
      ]);

      final buses = results[0] as List<BusSummary>;
      final lookups = results[1] as BusLookups;

      state = state.copyWith(
        isLoading: false,
        buses: buses,
        trackerDevices: lookups.trackerDevices,
        fuelTypes: lookups.fuelTypes,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<BusModel> fetchBusDetails(String busId) {
    return _repository.getBusById(busId);
  }

  Future<bool> saveBus(BusModel bus, {required bool isEdit}) async {
    state = state.copyWith(isSaving: true, errorMessage: null);
    try {
      if (isEdit) {
        await _repository.updateBus(bus);
      } else {
        await _repository.addBus(bus);
      }
      final updatedBuses = await _repository.getBuses();
      state = state.copyWith(isSaving: false, buses: updatedBuses);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, errorMessage: e.toString());
      return false;
    }
  }

  Future<bool> deleteBus(String busId) async {
    state = state.copyWith(isSaving: true, errorMessage: null);
    try {
      await _repository.deleteBus(busId);
      final updatedBuses = await _repository.getBuses();
      state = state.copyWith(isSaving: false, buses: updatedBuses);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, errorMessage: e.toString());
      return false;
    }
  }

  // TODO(api): `GET bus` returns minimal BusSummary without staff IDs.
  // Backend handles unassignment inside `PUT staff/{staffId}/status` when
  // Staff Management APIs are wired.
  List<BusModel> getBusesAssignedToStaff(String staffId) {
    return const [];
  }

  Future<void> unassignStaff(String staffId) async {
    // No-op until Staff Management status API is wired.
  }
}

final busManagementViewModelProvider =
    StateNotifierProvider<BusManagementViewModel, BusManagementState>((ref) {
  return BusManagementViewModel(ref.watch(busRepositoryProvider));
});
