import 'dart:convert';

import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/staff_model.dart';

/// Repository for Staff Management (Drivers & Caretakers) backed by the
/// deployed REST APIs.
class StaffRepository {
  final ApiClient _apiClient;

  StaffRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  dynamic _decode(dynamic data) {
    if (data is String && data.trim().isNotEmpty) {
      return jsonDecode(data);
    }
    return data;
  }

  /// `GET staff` — returns staff summary list (reused by Bus Management
  /// dropdowns).
  Future<List<StaffSummary>> getStaff({
    StaffRole? role,
    bool? isActive,
    String? search,
  }) async {
    final query = <String, dynamic>{};
    if (role != null) query['role'] = role.apiValue;
    if (isActive != null) query['isActive'] = isActive;
    if (search != null && search.trim().isNotEmpty) {
      query['search'] = search.trim();
    }

    final response = await _apiClient.get(
      ApiEndpoints.staff,
      query: query.isEmpty ? null : query,
    );
    if (response.statusCode == 204 || response.data == null) {
      return const [];
    }
    final decoded = _decode(response.data);
    if (decoded is List) {
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(StaffSummary.fromJson)
          .toList();
    }
    return const [];
  }

  /// `GET staff/{staffId}` — fetches full staff details for editing.
  Future<StaffMember> getStaffById(String staffId) async {
    final response = await _apiClient.get('${ApiEndpoints.staff}/$staffId');
    final decoded = _decode(response.data);
    if (decoded is Map<String, dynamic>) {
      return StaffMember.fromJson(decoded);
    }
    throw Exception('Unexpected response format while fetching staff details.');
  }

  /// `POST staff` — creates a new Driver or Caretaker record.
  Future<void> addStaff(StaffMember member, {String? password}) async {
    await _apiClient.post(
      ApiEndpoints.staff,
      data: member.toJson(password: password),
    );
  }

  /// `PUT staff/{staffId}` — updates an existing Driver or Caretaker record
  /// (password omitted).
  Future<void> updateStaff(StaffMember member) async {
    await _apiClient.put(
      '${ApiEndpoints.staff}/${member.id}',
      data: member.toJson(),
    );
  }

  /// `PUT staff/{staffId}/status` — disables or enables a staff member.
  /// When disabling, passes `unassignFromBuses: true` and returns any
  /// `unassignedBusIds` reported by the backend.
  Future<List<String>> setStaffActiveStatus(
    String staffId,
    bool isActive, {
    bool unassignFromBuses = true,
  }) async {
    final response = await _apiClient.put(
      '${ApiEndpoints.staff}/$staffId/status',
      data: {
        'isActive': isActive,
        if (!isActive) 'unassignFromBuses': unassignFromBuses,
      },
    );
    final decoded = _decode(response.data);
    if (decoded is Map<String, dynamic>) {
      final rawIds = decoded['unassignedBusIds'];
      if (rawIds is List) {
        return rawIds.map((e) => e.toString()).toList();
      }
    }
    return const [];
  }
}
