import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/app_constants.dart';
import '../../../data/models/route_management_model.dart';
import '../viewmodel/route_management_viewmodel.dart';

class AssignStudentsScreen extends ConsumerStatefulWidget {
  final RouteManagementDetail route;
  final bool initialIsInRoute;

  const AssignStudentsScreen({
    super.key,
    required this.route,
    required this.initialIsInRoute,
  });

  @override
  ConsumerState<AssignStudentsScreen> createState() =>
      _AssignStudentsScreenState();
}

class _AssignStudentsScreenState extends ConsumerState<AssignStudentsScreen> {
  static const _dayLabels = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  final _dateFormat = DateFormat('dd-MMM-yyyy');
  final _searchCtrl = TextEditingController();

  late bool _isInRoute;
  bool _isLoadingAssigned = true;
  bool _isSearching = false;
  List<RouteStudentItem> _searchResults = const [];
  List<RouteStudentAssignment> _assigned = [];

  @override
  void initState() {
    super.initState();
    _isInRoute = widget.initialIsInRoute;
    _loadAssigned();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadAssigned() async {
    setState(() => _isLoadingAssigned = true);
    final list = await ref
        .read(routeManagementViewModelProvider.notifier)
        .getAssignedStudents(
          routeId: widget.route.id,
          isInRoute: _isInRoute,
        );
    if (!mounted) return;
    setState(() {
      _assigned = list;
      _isLoadingAssigned = false;
    });
  }

  Future<void> _switchDirection(bool isInRoute) async {
    if (_isInRoute == isInRoute) return;
    setState(() {
      _isInRoute = isInRoute;
      _searchResults = const [];
      _searchCtrl.clear();
    });
    await _loadAssigned();
  }

  Future<void> _runSearch() async {
    final query = _searchCtrl.text.trim();
    if (query.isEmpty) {
      setState(() => _searchResults = const []);
      return;
    }
    setState(() => _isSearching = true);
    final results = await ref
        .read(routeManagementViewModelProvider.notifier)
        .searchStudents(query);
    if (!mounted) return;
    setState(() {
      _searchResults = results;
      _isSearching = false;
    });
  }

  void _assignStudent(RouteStudentItem student) {
    final alreadyExists =
        _assigned.any((a) => a.studentId == student.studentId);
    if (alreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${student.name} is already assigned to this ${_isInRoute ? 'In' : 'Out'} route.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _assigned.insert(
        0,
        RouteStudentAssignment(
          studentId: student.studentId,
          name: student.name,
          className: student.className,
          stopId: widget.route.stops.isNotEmpty
              ? widget.route.stops.first.id
              : null,
          daysOfWeek: const [1, 2, 3, 4, 5, 6],
          billingStartDate:
              student.defaultBillingStartDate ?? DateTime.now(),
        ),
      );
      _searchResults = _searchResults
          .where((s) => s.studentId != student.studentId)
          .toList();
    });
  }

  void _removeStudent(int index) {
    setState(() => _assigned.removeAt(index));
  }

  void _toggleDay(int index, int dayIndex) {
    final current = List<int>.from(_assigned[index].daysOfWeek);
    if (current.contains(dayIndex)) {
      current.remove(dayIndex);
    } else {
      current.add(dayIndex);
      current.sort();
    }
    setState(() {
      _assigned[index] = _assigned[index].copyWith(daysOfWeek: current);
    });
  }

  Future<void> _pickBillingDate(int index) async {
    final current = _assigned[index].billingStartDate ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _assigned[index] = _assigned[index].copyWith(billingStartDate: picked);
      });
    }
  }

  Future<void> _onSave() async {
    final ok = await ref
        .read(routeManagementViewModelProvider.notifier)
        .saveAssignedStudents(
          routeId: widget.route.id,
          isInRoute: _isInRoute,
          students: _assigned,
        );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Saved ${_assigned.length} student(s) for ${_isInRoute ? 'In' : 'Out'} Route',
          ),
        ),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref.watch(routeManagementViewModelProvider).isSaving;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Assign Students', style: TextStyle(fontSize: 17)),
            Text(
              widget.route.name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('In Route')),
                        selected: _isInRoute,
                        onSelected: (_) => _switchDirection(true),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('Out Route')),
                        selected: !_isInRoute,
                        onSelected: (_) => _switchDirection(false),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchCtrl,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _runSearch(),
                  decoration: InputDecoration(
                    hintText: 'Search students by name or class...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_searchCtrl.text.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchResults = const []);
                            },
                          ),
                        IconButton(
                          icon: const Icon(Icons.arrow_forward),
                          tooltip: 'Search',
                          onPressed: _runSearch,
                        ),
                      ],
                    ),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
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
                  onChanged: (_) => setState(() {}),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_isSearching)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_searchResults.isNotEmpty) ...[
                  Text(
                    'SEARCH RESULTS (${_searchResults.length})',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade700,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ..._searchResults.map(
                    (student) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: ListTile(
                        dense: true,
                        title: Text(
                          student.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(student.className),
                        trailing: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            minimumSize: const Size(0, 34),
                          ),
                          onPressed: () => _assignStudent(student),
                          child: const Text('Assign'),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Row(
                  children: [
                    Text(
                      'ASSIGNED STUDENTS (${_assigned.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade700,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _isInRoute ? 'In Route' : 'Out Route',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.PRIMARY,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_isLoadingAssigned)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_assigned.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: const Text(
                      'No students assigned yet. Search above and tap Assign.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                  )
                else
                  ...List.generate(_assigned.length, (index) {
                    final item = _assigned[index];
                    final validStopId = widget.route.stops
                            .any((s) => s.id == item.stopId)
                        ? item.stopId
                        : null;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.className,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: () => _removeStudent(index),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.orange.shade800,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text('Remove'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Bus Stop',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          DropdownButtonFormField<String?>(
                            value: validStopId,
                            isExpanded: true,
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide:
                                    BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            items: [
                              const DropdownMenuItem<String?>(
                                value: null,
                                child: Text('Select bus stop'),
                              ),
                              ...widget.route.stops.map(
                                (s) => DropdownMenuItem<String?>(
                                  value: s.id,
                                  child: Text(
                                    s.address,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                            onChanged: (v) {
                              setState(() {
                                _assigned[index] =
                                    _assigned[index].copyWith(stopId: v);
                              });
                            },
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Days of Week',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(7, (dayIdx) {
                              final selected =
                                  item.daysOfWeek.contains(dayIdx);
                              return InkWell(
                                borderRadius: BorderRadius.circular(6),
                                onTap: () => _toggleDay(index, dayIdx),
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? AppColors.PRIMARY
                                        : Colors.grey.shade200,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    _dayLabels[dayIdx],
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: selected
                                          ? Colors.white
                                          : Colors.grey.shade700,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Billing Start Date',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () => _pickBillingDate(index),
                            child: InputDecorator(
                              decoration: InputDecoration(
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                suffixIcon: const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 18,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide:
                                      BorderSide(color: Colors.grey.shade300),
                                ),
                              ),
                              child: Text(
                                item.billingStartDate != null
                                    ? _dateFormat
                                        .format(item.billingStartDate!)
                                    : 'Select date',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: isSaving ? null : () => context.pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: isSaving ? null : _onSave,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      child: isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
