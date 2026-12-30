import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/utils/app_constants.dart';
import '../../../data/models/staff_model.dart';
import '../viewmodel/staff_management_viewmodel.dart';

enum _RoleFilter { all, driver, caretaker }

enum _StatusFilter { all, active, disabled }

class StaffListScreen extends ConsumerStatefulWidget {
  const StaffListScreen({super.key});

  @override
  ConsumerState<StaffListScreen> createState() => _StaffListScreenState();
}

class _StaffListScreenState extends ConsumerState<StaffListScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  _RoleFilter _roleFilter = _RoleFilter.all;
  _StatusFilter _statusFilter = _StatusFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddOptionsSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Add Staff Member',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.drive_eta_outlined),
                title: const Text('Add Driver'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  context.push(
                    Constants.STAFF_FORM_ROUTE,
                    extra: const StaffFormArgs(role: StaffRole.driver),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: const Text('Add Caretaker'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  context.push(
                    Constants.STAFF_FORM_ROUTE,
                    extra: const StaffFormArgs(role: StaffRole.caretaker),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openEditStaff(StaffSummary summary) async {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final fullMember = await ref
          .read(staffManagementViewModelProvider.notifier)
          .fetchStaffDetails(summary.id);
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      context.push(
        Constants.STAFF_FORM_ROUTE,
        extra: StaffFormArgs(role: fullMember.role, member: fullMember),
      );
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load staff details: $e')),
      );
    }
  }

  Future<void> _onToggleStatus(StaffSummary member) async {
    final staffVm = ref.read(staffManagementViewModelProvider.notifier);

    if (member.isActive) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Disable ${member.role.label}'),
          content: Text(
            'Are you sure you want to disable ${member.fullName}?\n\n'
            'If assigned to any bus, they will be automatically unassigned.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ERROR,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Disable'),
            ),
          ],
        ),
      );

      if (confirmed == true) {
        final unassignedBusIds =
            await staffVm.setStaffActiveStatus(member.id, false);
        if (!mounted) return;
        if (unassignedBusIds == null) {
          final err = ref.read(staffManagementViewModelProvider).errorMessage;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(err ?? 'Failed to disable staff member')),
          );
        } else {
          final msg = unassignedBusIds.isEmpty
              ? '${member.fullName} disabled'
              : '${member.fullName} disabled and unassigned from ${unassignedBusIds.length} bus(es)';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(msg)),
          );
        }
      }
    } else {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Enable ${member.role.label}'),
          content: Text('Re-enable ${member.fullName}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Enable'),
            ),
          ],
        ),
      );

      if (confirmed == true) {
        final result = await staffVm.setStaffActiveStatus(member.id, true);
        if (!mounted) return;
        if (result == null) {
          final err = ref.read(staffManagementViewModelProvider).errorMessage;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(err ?? 'Failed to enable staff member')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${member.fullName} enabled')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(staffManagementViewModelProvider);
    final query = _searchQuery.trim().toLowerCase();

    final filtered = state.staff.where((m) {
      if (_roleFilter == _RoleFilter.driver && m.role != StaffRole.driver) {
        return false;
      }
      if (_roleFilter == _RoleFilter.caretaker &&
          m.role != StaffRole.caretaker) {
        return false;
      }
      if (_statusFilter == _StatusFilter.active && !m.isActive) return false;
      if (_statusFilter == _StatusFilter.disabled && m.isActive) return false;
      if (query.isEmpty) return true;
      final phone = (m.phone ?? '').toLowerCase();
      return m.fullName.toLowerCase().contains(query) || phone.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Staff Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Staff',
            onPressed: _showAddOptionsSheet,
          ),
        ],
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.errorMessage != null && state.staff.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () => ref
                              .read(staffManagementViewModelProvider.notifier)
                              .loadStaff(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (v) => setState(() => _searchQuery = v),
                        decoration: InputDecoration(
                          hintText: 'Search by name or phone',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: AppColors.PRIMARY,
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          ChoiceChip(
                            label: const Text('All'),
                            selected: _roleFilter == _RoleFilter.all,
                            onSelected: (_) =>
                                setState(() => _roleFilter = _RoleFilter.all),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Drivers'),
                            selected: _roleFilter == _RoleFilter.driver,
                            onSelected: (_) => setState(
                                () => _roleFilter = _RoleFilter.driver),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Caretakers'),
                            selected: _roleFilter == _RoleFilter.caretaker,
                            onSelected: (_) => setState(
                                () => _roleFilter = _RoleFilter.caretaker),
                          ),
                          const SizedBox(width: 16),
                          FilterChip(
                            label: Text(
                              _statusFilter == _StatusFilter.all
                                  ? 'Status: All'
                                  : _statusFilter == _StatusFilter.active
                                      ? 'Active'
                                      : 'Disabled',
                            ),
                            selected: _statusFilter != _StatusFilter.all,
                            onSelected: (_) {
                              setState(() {
                                _statusFilter = switch (_statusFilter) {
                                  _StatusFilter.all => _StatusFilter.active,
                                  _StatusFilter.active =>
                                    _StatusFilter.disabled,
                                  _StatusFilter.disabled => _StatusFilter.all,
                                };
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: filtered.isEmpty
                          ? const Center(
                              child: Text(
                                'No matching staff found.',
                                style: TextStyle(color: Colors.black54),
                              ),
                            )
                          : RefreshIndicator(
                              onRefresh: () => ref
                                  .read(
                                      staffManagementViewModelProvider.notifier)
                                  .loadStaff(),
                              child: ListView.separated(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 4, 16, 16),
                                itemCount: filtered.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 10),
                                itemBuilder: (context, index) {
                                  final member = filtered[index];
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.grey.shade200,
                                      ),
                                    ),
                                    child: ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 6,
                                      ),
                                      leading: CircleAvatar(
                                        backgroundColor: member.isActive
                                            ? AppColors.PRIMARY
                                                .withValues(alpha: 0.12)
                                            : Colors.grey.shade200,
                                        child: Text(
                                          member.initials,
                                          style: TextStyle(
                                            color: member.isActive
                                                ? AppColors.PRIMARY
                                                : Colors.grey.shade600,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                      title: Text(
                                        member.fullName,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                          color: member.isActive
                                              ? Colors.black87
                                              : Colors.grey.shade600,
                                        ),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (member.phone != null &&
                                              member.phone!.isNotEmpty)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 2),
                                              child: Text(
                                                member.phone!,
                                                style: TextStyle(
                                                  color: Colors.grey.shade600,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              _buildTag(
                                                member.role.label,
                                                member.role == StaffRole.driver
                                                    ? AppColors.PRIMARY
                                                    : const Color(0xFF06B6D4),
                                              ),
                                              if (!member.isActive) ...[
                                                const SizedBox(width: 6),
                                                _buildTag(
                                                  'Disabled',
                                                  AppColors.ERROR,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ],
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon:
                                                const Icon(Icons.edit_outlined),
                                            tooltip: 'Edit',
                                            onPressed: () =>
                                                _openEditStaff(member),
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              member.isActive
                                                  ? Icons.block_outlined
                                                  : Icons.check_circle_outline,
                                              color: member.isActive
                                                  ? AppColors.ERROR
                                                  : Colors.green.shade700,
                                            ),
                                            tooltip: member.isActive
                                                ? 'Disable'
                                                : 'Enable',
                                            onPressed: () =>
                                                _onToggleStatus(member),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                    ),
                  ],
                ),
    );
  }

  Widget _buildTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
