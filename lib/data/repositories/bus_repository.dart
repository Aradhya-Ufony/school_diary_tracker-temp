import 'dart:convert';

import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../models/bus_model.dart';

/// Repository for Bus Management backed by the deployed REST APIs.
class BusRepository {
  final ApiClient _apiClient;

  BusRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  dynamic _decode(dynamic data) {
    if (data is String && data.trim().isNotEmpty) {
      return jsonDecode(data);
    }
    return data;
  }

  /// `GET bus` — returns minimal bus list (`id`, `name`, `regNumber`,
  /// `isAssignedToRoute`).
  Future<List<BusSummary>> getBuses({String? search}) async {
    final query = (search != null && search.trim().isNotEmpty)
        ? {'search': search.trim()}
        : null;
    final response = await _apiClient.get(ApiEndpoints.bus, query: query);
    if (response.statusCode == 204 || response.data == null) {
      return const [];
    }
    final decoded = _decode(response.data);
    if (decoded is List) {
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(BusSummary.fromJson)
          .toList();
    }
    return const [];
  }

  /// `GET bus/{busId}` — returns full bus details for the Edit screen.
  Future<BusModel> getBusById(String busId) async {
    final response = await _apiClient.get('${ApiEndpoints.bus}/$busId');
    final decoded = _decode(response.data);
    if (decoded is Map<String, dynamic>) {
      return BusModel.fromJson(decoded);
    }
    throw Exception('Unexpected response format while fetching bus details.');
  }

  /// `GET bus/lookups` — returns tracker devices and fuel types dropdowns.
  Future<BusLookups> getLookups() async {
    final response = await _apiClient.get(ApiEndpoints.busLookups);
    final decoded = _decode(response.data);
    if (decoded is Map<String, dynamic>) {
      return BusLookups.fromJson(decoded);
    }
    return const BusLookups();
  }

  /// `POST bus` — creates a new bus record.
  Future<void> addBus(BusModel bus) async {
    await _apiClient.post(
      ApiEndpoints.bus,
      data: bus.toJson(),
    );
  }

  /// `PUT bus/{busId}` — updates an existing bus record.
  Future<void> updateBus(BusModel bus) async {
    await _apiClient.put(
      '${ApiEndpoints.bus}/${bus.id}',
      data: bus.toJson(),
    );
  }

  /// `DELETE bus/{busId}` — deletes a bus record.
  Future<void> deleteBus(String busId) async {
    await _apiClient.delete('${ApiEndpoints.bus}/$busId');
  }
}
