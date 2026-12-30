import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../data/models/staff_model.dart';
import '../../../data/repositories/staff_repository.dart';

class StaffManagementState {
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final List<StaffSummary> staff;

  const StaffManagementState({
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.staff = const [],
  });

  List<StaffSummary> get activeDrivers => staff
      .where((s) => s.role == StaffRole.driver && s.isActive)
      .toList();

  List<StaffSummary> get activeCaretakers => staff
      .where((s) => s.role == StaffRole.caretaker && s.isActive)
      .toList();

  StaffSummary? findById(String? id) {
    if (id == null) return null;
    for (final member in staff) {
      if (member.id == id) return member;
    }
    return null;
  }

  StaffManagementState copyWith({
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    List<StaffSummary>? staff,
  }) {
    return StaffManagementState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      staff: staff ?? this.staff,
    );
  }
}

class StaffManagementViewModel extends StateNotifier<StaffManagementState> {
  final StaffRepository _repository;

  StaffManagementViewModel(this._repository)
      : super(const StaffManagementState()) {
    loadStaff();
  }

  Future<void> loadStaff() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final list = await _repository.getStaff();
      state = state.copyWith(isLoading: false, staff: list);
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<StaffMember> fetchStaffDetails(String staffId) {
    return _repository.getStaffById(staffId);
  }

  Future<bool> saveStaff(
    StaffMember member, {
    required bool isEdit,
    String? password,
  }) async {
    state = state.copyWith(isSaving: true, errorMessage: null);
    try {
      if (isEdit) {
        await _repository.updateStaff(member);
      } else {
        await _repository.addStaff(member, password: password);
      }
      final updated = await _repository.getStaff();
      state = state.copyWith(isSaving: false, staff: updated);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, errorMessage: e.toString());
      return false;
    }
  }

  /// Disables or enables [staffId]. Returns `unassignedBusIds` reported by the
  /// backend when disabling, or `null` on failure.
  Future<List<String>?> setStaffActiveStatus(
    String staffId,
    bool isActive,
  ) async {
    state = state.copyWith(errorMessage: null);
    try {
      final unassignedBusIds = await _repository.setStaffActiveStatus(
        staffId,
        isActive,
        unassignFromBuses: !isActive,
      );
      final updated = await _repository.getStaff();
      state = state.copyWith(staff: updated);
      return unassignedBusIds;
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
      return null;
    }
  }
}

final staffManagementViewModelProvider =
    StateNotifierProvider<StaffManagementViewModel, StaffManagementState>(
        (ref) {
  return StaffManagementViewModel(ref.watch(staffRepositoryProvider));
});
