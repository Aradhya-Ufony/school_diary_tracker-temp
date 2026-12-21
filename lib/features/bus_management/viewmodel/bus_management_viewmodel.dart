import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../data/models/bus_model.dart';
import '../../../data/repositories/bus_repository.dart';

class BusManagementState {
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final List<BusModel> buses;
  final List<BusLookupOption> trackerDevices;
  final List<BusLookupOption> fuelTypes;
  final List<BusLookupOption> drivers;
  final List<BusLookupOption> caretakers;
  final List<BusLookupOption> secondaryCaretakers;

  const BusManagementState({
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.buses = const [],
    this.trackerDevices = const [],
    this.fuelTypes = const [],
    this.drivers = const [],
    this.caretakers = const [],
    this.secondaryCaretakers = const [],
  });

  BusManagementState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    List<BusModel>? buses,
    List<BusLookupOption>? trackerDevices,
    List<BusLookupOption>? fuelTypes,
    List<BusLookupOption>? drivers,
    List<BusLookupOption>? caretakers,
    List<BusLookupOption>? secondaryCaretakers,
  }) {
    return BusManagementState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      buses: buses ?? this.buses,
      trackerDevices: trackerDevices ?? this.trackerDevices,
      fuelTypes: fuelTypes ?? this.fuelTypes,
      drivers: drivers ?? this.drivers,
      caretakers: caretakers ?? this.caretakers,
      secondaryCaretakers: secondaryCaretakers ?? this.secondaryCaretakers,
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
        _repository.getTrackerDevices(),
        _repository.getFuelTypes(),
        _repository.getDrivers(),
        _repository.getCaretakers(),
        _repository.getSecondaryCaretakers(),
      ]);

      state = state.copyWith(
        isLoading: false,
        buses: results[0] as List<BusModel>,
        trackerDevices: results[1] as List<BusLookupOption>,
        fuelTypes: results[2] as List<BusLookupOption>,
        drivers: results[3] as List<BusLookupOption>,
        caretakers: results[4] as List<BusLookupOption>,
        secondaryCaretakers: results[5] as List<BusLookupOption>,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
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

  List<BusModel> getBusesAssignedToStaff(String staffId) {
    return state.buses
        .where((b) =>
            b.driverId == staffId ||
            b.caretakerId == staffId ||
            b.secondaryCaretakerId == staffId)
        .toList();
  }

  Future<void> unassignStaff(String staffId) async {
    await _repository.unassignStaffFromBuses(staffId);
    final updatedBuses = await _repository.getBuses();
    state = state.copyWith(buses: updatedBuses);
  }
}

final busManagementViewModelProvider =
    StateNotifierProvider<BusManagementViewModel, BusManagementState>((ref) {
  return BusManagementViewModel(ref.watch(busRepositoryProvider));
});
