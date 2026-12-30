import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/utils/app_constants.dart';
import '../../../data/models/route_management_model.dart';
import '../viewmodel/route_management_viewmodel.dart';

class RouteListScreen extends ConsumerStatefulWidget {
  const RouteListScreen({super.key});

  @override
  ConsumerState<RouteListScreen> createState() => _RouteListScreenState();
}

class _RouteListScreenState extends ConsumerState<RouteListScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _formatTime(String hhmm) {
    final parts = hhmm.split(':');
    if (parts.length != 2) return hhmm;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null) return hhmm;
    final tod = TimeOfDay(hour: h, minute: m);
    return tod.format(context);
  }

  TimeOfDay _parseTime(String hhmm) {
    final parts = hhmm.split(':');
    final h = parts.length == 2 ? (int.tryParse(parts[0]) ?? 7) : 7;
    final m = parts.length == 2 ? (int.tryParse(parts[1]) ?? 0) : 0;
    return TimeOfDay(hour: h, minute: m);
  }

  String _toHHmm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  Future<void> _openEditRoute(String routeId) async {
    try {
      final detail = await ref
          .read(routeManagementViewModelProvider.notifier)
          .fetchRouteDetails(routeId);
      if (!mounted) return;
      context.push(Constants.ROUTE_FORM_ROUTE, extra: detail);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load route details: $e')),
      );
    }
  }

  Future<void> _openAssignStudents(
    RouteManagementSummary route, {
    required bool isInRoute,
  }) async {
    try {
      final detail = await ref
          .read(routeManagementViewModelProvider.notifier)
          .fetchRouteDetails(route.id);
      if (!mounted) return;
      context.push(
        Constants.ROUTE_ASSIGN_STUDENTS_ROUTE,
        extra: AssignStudentsArgs(route: detail, isInRoute: isInRoute),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to open student assignment: $e')),
      );
    }
  }

  Future<void> _showScheduleDialog(
    RouteManagementSummary route,
    RouteActionType action,
  ) async {
    TimeOfDay start = _parseTime(route.startTime);
    TimeOfDay end = _parseTime(route.endTime);
    final bool startDisabled = action == RouteActionType.extend;
    final title = switch (action) {
      RouteActionType.start => 'Start Route',
      RouteActionType.extend => 'Extend Route',
      RouteActionType.reschedule => 'Reschedule Route',
      _ => 'Route Action',
    };
    final submitLabel = switch (action) {
      RouteActionType.start => 'Start',
      RouteActionType.extend => 'Extend',
      RouteActionType.reschedule => 'Reschedule',
      _ => 'Confirm',
    };

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                route.name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                enabled: !startDisabled,
                title: const Text('Start Time'),
                trailing: Text(
                  start.format(ctx),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: startDisabled ? Colors.grey : AppColors.PRIMARY,
                  ),
                ),
                onTap: startDisabled
                    ? null
                    : () async {
                        final picked = await showTimePicker(
                          context: ctx,
                          initialTime: start,
                        );
                        if (picked != null) {
                          setDialogState(() => start = picked);
                        }
                      },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('End Time'),
                trailing: Text(
                  end.format(ctx),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.PRIMARY,
                  ),
                ),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: ctx,
                    initialTime: end,
                  );
                  if (picked != null) {
                    setDialogState(() => end = picked);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(submitLabel),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true || !mounted) return;
    final ok = await ref
        .read(routeManagementViewModelProvider.notifier)
        .performAction(
          routeId: route.id,
          action: action,
          startTime: _toHHmm(start),
          endTime: _toHHmm(end),
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? '$title completed' : 'Failed to update route'),
      ),
    );
  }

  Future<void> _confirmStopRoute(RouteManagementSummary route) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Stop Route'),
        content: Text('Stop "${route.name}"?'),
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
            child: const Text('Stop'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await ref
        .read(routeManagementViewModelProvider.notifier)
        .performAction(routeId: route.id, action: RouteActionType.stop);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Route stopped' : 'Failed to stop route')),
    );
  }

  Future<void> _showSendMessageDialog(RouteManagementSummary route) async {
    final messageCtrl = TextEditingController();
    bool sendSms = false;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Send Message'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: messageCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Please enter message',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
                title: const Text('Also send SMS to selected recipients'),
                value: sendSms,
                onChanged: (v) => setDialogState(() => sendSms = v ?? false),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                if (messageCtrl.text.trim().isEmpty) return;
                Navigator.pop(ctx, true);
              },
              child: const Text('Post'),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true || !mounted) return;
    await ref.read(routeManagementViewModelProvider.notifier).performAction(
          routeId: route.id,
          action: RouteActionType.message,
          message: messageCtrl.text.trim(),
          sendSms: sendSms,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Message queued for ${route.name}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(routeManagementViewModelProvider);
    final query = _searchQuery.trim().toLowerCase();
    final filtered = query.isEmpty
        ? state.routes
        : state.routes.where((r) {
            return r.name.toLowerCase().contains(query) ||
                (r.busName ?? '').toLowerCase().contains(query);
          }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Route Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add New Route',
            onPressed: () => context.push(Constants.ROUTE_FORM_ROUTE),
          ),
        ],
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _searchQuery = v),
                    decoration: InputDecoration(
                      hintText: 'Search by route or bus name',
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
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            state.routes.isEmpty
                                ? 'No routes found. Tap + to add a route.'
                                : 'No matching routes found.',
                            style: const TextStyle(color: Colors.black54),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final route = filtered[index];
                            return Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              route.name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              [
                                                if (route.busName != null &&
                                                    route.busName!.isNotEmpty)
                                                  route.busName!,
                                                '${_formatTime(route.startTime)} - ${_formatTime(route.endTime)}',
                                              ].join(' • '),
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                            if (route.isRunning) ...[
                                              const SizedBox(height: 6),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                  vertical: 2,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.green
                                                      .withValues(alpha: 0.12),
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                ),
                                                child: Text(
                                                  'Running',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        Colors.green.shade800,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.edit_outlined),
                                        tooltip: 'Edit Route',
                                        onPressed: () =>
                                            _openEditRoute(route.id),
                                      ),
                                      PopupMenuButton<RouteActionType>(
                                        tooltip: 'Options',
                                        onSelected: (action) {
                                          switch (action) {
                                            case RouteActionType.start:
                                            case RouteActionType.extend:
                                            case RouteActionType.reschedule:
                                              _showScheduleDialog(
                                                  route, action);
                                            case RouteActionType.stop:
                                              _confirmStopRoute(route);
                                            case RouteActionType.message:
                                              _showSendMessageDialog(route);
                                          }
                                        },
                                        itemBuilder: (_) => [
                                          if (!route.isRunning)
                                            const PopupMenuItem(
                                              value: RouteActionType.start,
                                              child: Text('Start'),
                                            )
                                          else ...[
                                            const PopupMenuItem(
                                              value: RouteActionType.stop,
                                              child: Text('Stop'),
                                            ),
                                            const PopupMenuItem(
                                              value: RouteActionType.extend,
                                              child: Text('Extend'),
                                            ),
                                          ],
                                          const PopupMenuItem(
                                            value: RouteActionType.reschedule,
                                            child: Text('Reschedule'),
                                          ),
                                          const PopupMenuItem(
                                            value: RouteActionType.message,
                                            child: Text('Send Message'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const Divider(height: 16),
                                  Row(
                                    children: [
                                      Text(
                                        'Assign Students:',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade700,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      TextButton(
                                        onPressed: () => _openAssignStudents(
                                          route,
                                          isInRoute: true,
                                        ),
                                        style: TextButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: const Text('In Route'),
                                      ),
                                      Text(
                                        '|',
                                        style: TextStyle(
                                            color: Colors.grey.shade400),
                                      ),
                                      TextButton(
                                        onPressed: () => _openAssignStudents(
                                          route,
                                          isInRoute: false,
                                        ),
                                        style: TextButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: const Text('Out Route'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
