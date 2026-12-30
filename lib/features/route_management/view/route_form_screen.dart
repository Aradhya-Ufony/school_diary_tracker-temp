import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/app_constants.dart';
import '../../../data/models/route_management_model.dart';
import '../../bus_management/viewmodel/bus_management_viewmodel.dart';
import '../viewmodel/route_management_viewmodel.dart';

class RouteFormScreen extends ConsumerStatefulWidget {
  final RouteManagementDetail? route;

  const RouteFormScreen({super.key, this.route});

  bool get isEdit => route != null;

  @override
  ConsumerState<RouteFormScreen> createState() => _RouteFormScreenState();
}

class _StopRowControllers {
  final String id;
  final TextEditingController addressCtrl;
  String? slabId;
  final double? latitude;
  final double? longitude;
  final String? placeId;

  _StopRowControllers({
    required this.id,
    String address = '',
    this.slabId,
    this.latitude,
    this.longitude,
    this.placeId,
  }) : addressCtrl = TextEditingController(text: address);

  void dispose() => addressCtrl.dispose();
}

class _RouteFormScreenState extends ConsumerState<RouteFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _licenseCtrl;
  late final TextEditingController _avgSpeedCtrl;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  String? _schoolBusId;
  late List<_StopRowControllers> _stops;

  @override
  void initState() {
    super.initState();
    final r = widget.route;
    _nameCtrl = TextEditingController(text: r?.name ?? '');
    _licenseCtrl =
        TextEditingController(text: r?.vehicleLicenseNumber ?? '');
    _avgSpeedCtrl =
        TextEditingController(text: (r?.averageSpeed ?? 25).toString());
    _startTime = _parseTime(r?.startTime ?? '07:00');
    _endTime = _parseTime(r?.endTime ?? '07:45');
    _schoolBusId = r?.schoolBusId;

    if (r != null && r.stops.isNotEmpty) {
      _stops = r.stops
          .map(
            (s) => _StopRowControllers(
              id: s.id,
              address: s.address,
              slabId: s.slabId,
              latitude: s.latitude,
              longitude: s.longitude,
              placeId: s.placeId,
            ),
          )
          .toList();
    } else {
      _stops = [
        _StopRowControllers(id: 'stop_${DateTime.now().microsecondsSinceEpoch}_1'),
        _StopRowControllers(id: 'stop_${DateTime.now().microsecondsSinceEpoch}_2'),
      ];
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _licenseCtrl.dispose();
    _avgSpeedCtrl.dispose();
    for (final s in _stops) {
      s.dispose();
    }
    super.dispose();
  }

  TimeOfDay _parseTime(String hhmm) {
    final parts = hhmm.split(':');
    final h = parts.length == 2 ? (int.tryParse(parts[0]) ?? 7) : 7;
    final m = parts.length == 2 ? (int.tryParse(parts[1]) ?? 0) : 0;
    return TimeOfDay(hour: h, minute: m);
  }

  String _toHHmm(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  int _toMinutes(TimeOfDay t) => t.hour * 60 + t.minute;

  void _addStop() {
    setState(() {
      _stops.add(
        _StopRowControllers(
          id: 'stop_${DateTime.now().microsecondsSinceEpoch}',
        ),
      );
    });
  }

  void _removeStop(int index) {
    if (_stops.length <= 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A route should have at least 2 stops (Start & End).'),
        ),
      );
      return;
    }
    setState(() {
      final removed = _stops.removeAt(index);
      removed.dispose();
    });
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all mandatory fields (*)')),
      );
      return;
    }
    if (_toMinutes(_endTime) < _toMinutes(_startTime)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('End Time cannot be earlier than Start Time'),
        ),
      );
      return;
    }

    final buses = ref.read(busManagementViewModelProvider).buses;
    String? busName = widget.route?.schoolBusName;
    if (_schoolBusId != null) {
      for (final b in buses) {
        if (b.id == _schoolBusId) {
          busName = b.name;
          break;
        }
      }
    }

    final detail = RouteManagementDetail(
      id: widget.route?.id ?? '',
      name: _nameCtrl.text.trim(),
      vehicleLicenseNumber: _licenseCtrl.text.trim().isEmpty
          ? null
          : _licenseCtrl.text.trim(),
      startTime: _toHHmm(_startTime),
      endTime: _toHHmm(_endTime),
      averageSpeed: int.tryParse(_avgSpeedCtrl.text.trim()) ?? 25,
      schoolBusId: _schoolBusId,
      schoolBusName: busName,
      isRunning: widget.route?.isRunning ?? false,
      stops: List.generate(
        _stops.length,
        (i) => RouteStopModel(
          id: _stops[i].id,
          order: i + 1,
          address: _stops[i].addressCtrl.text.trim(),
          latitude: _stops[i].latitude,
          longitude: _stops[i].longitude,
          placeId: _stops[i].placeId,
          slabId: _stops[i].slabId,
        ),
      ),
    );

    final ok = await ref
        .read(routeManagementViewModelProvider.notifier)
        .saveRoute(detail, isEdit: widget.isEdit);

    if (!mounted) return;
    if (ok) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final routeState = ref.watch(routeManagementViewModelProvider);
    final busState = ref.watch(busManagementViewModelProvider);

    final busOptions = <DropdownMenuItem<String?>>[
      const DropdownMenuItem<String?>(
        value: null,
        child: Text('-- Select any school bus --'),
      ),
      ...busState.buses.map(
        (b) => DropdownMenuItem<String?>(
          value: b.id,
          child: Text('${b.name} (${b.regNumber})'),
        ),
      ),
    ];

    if (_schoolBusId != null &&
        !busState.buses.any((b) => b.id == _schoolBusId)) {
      busOptions.add(
        DropdownMenuItem<String?>(
          value: _schoolBusId,
          child: Text(widget.route?.schoolBusName ?? _schoolBusId!),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(widget.isEdit ? 'Edit Route' : 'Create Route'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildSectionCard(
                    title: 'ROUTE DETAILS',
                    children: [
                      _buildLabel('Name', requiredField: true),
                      TextFormField(
                        controller: _nameCtrl,
                        decoration: _inputDecoration(
                          hint: 'e.g. Pimple Saudagar to School',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Name is required'
                            : null,
                      ),
                      const SizedBox(height: 14),
                      _buildLabel('Vehicle License Number'),
                      TextFormField(
                        controller: _licenseCtrl,
                        decoration: _inputDecoration(hint: 'e.g. MH-12 1928'),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTimeField(
                              label: 'Start Time',
                              value: _startTime,
                              onPicked: (t) => setState(() => _startTime = t),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTimeField(
                              label: 'End Time',
                              value: _endTime,
                              onPicked: (t) => setState(() => _endTime = t),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _buildLabel('Average Speed (mph)'),
                      TextFormField(
                        controller: _avgSpeedCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration(hint: 'e.g. 25'),
                      ),
                      const SizedBox(height: 14),
                      _buildLabel('School Bus'),
                      DropdownButtonFormField<String?>(
                        value: _schoolBusId,
                        isExpanded: true,
                        decoration: _inputDecoration(),
                        items: busOptions,
                        onChanged: (v) => setState(() => _schoolBusId = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSectionCard(
                    title: 'BUS STOPS',
                    trailing: TextButton.icon(
                      onPressed: _addStop,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add Stop'),
                    ),
                    children: [
                      ReorderableListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _stops.length,
                        onReorder: (oldIndex, newIndex) {
                          setState(() {
                            if (newIndex > oldIndex) newIndex--;
                            final item = _stops.removeAt(oldIndex);
                            _stops.insert(newIndex, item);
                          });
                        },
                        itemBuilder: (context, index) {
                          final stop = _stops[index];
                          final hint = index == 0
                              ? 'Start Address'
                              : (index == _stops.length - 1
                                  ? 'End Address'
                                  : 'Stop ${index + 1} Address');
                          return Container(
                            key: ValueKey(stop.id),
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    ReorderableDragStartListener(
                                      index: index,
                                      child: const Icon(
                                        Icons.drag_indicator,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Stop ${index + 1}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const Spacer(),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: AppColors.ERROR,
                                        size: 20,
                                      ),
                                      onPressed: () => _removeStop(index),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: stop.addressCtrl,
                                  decoration: _inputDecoration(hint: hint),
                                  validator: (v) =>
                                      (v == null || v.trim().isEmpty)
                                          ? 'Stop address is required'
                                          : null,
                                ),
                                if (widget.isEdit &&
                                    routeState.slabs.isNotEmpty) ...[
                                  const SizedBox(height: 10),
                                  _buildLabel('Distance Slab'),
                                  DropdownButtonFormField<String?>(
                                    value: routeState.slabs
                                            .any((s) => s.id == stop.slabId)
                                        ? stop.slabId
                                        : null,
                                    isExpanded: true,
                                    decoration: _inputDecoration(),
                                    items: [
                                      const DropdownMenuItem<String?>(
                                        value: null,
                                        child: Text('-- Select a slab --'),
                                      ),
                                      ...routeState.slabs.map(
                                        (s) => DropdownMenuItem<String?>(
                                          value: s.id,
                                          child: Text(s.label),
                                        ),
                                      ),
                                    ],
                                    onChanged: (v) =>
                                        setState(() => stop.slabId = v),
                                  ),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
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
                      onPressed:
                          routeState.isSaving ? null : () => context.pop(),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: routeState.isSaving ? null : _onSave,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                      ),
                      child: routeState.isSaving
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

  Widget _buildSectionCard({
    required String title,
    Widget? trailing,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                  color: Colors.black87,
                ),
              ),
              if (trailing != null) ...[
                const Spacer(),
                trailing,
              ],
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildLabel(String label, {bool requiredField = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          text: label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          children: requiredField
              ? const [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: AppColors.ERROR),
                  ),
                ]
              : null,
        ),
      ),
    );
  }

  Widget _buildTimeField({
    required String label,
    required TimeOfDay value,
    required ValueChanged<TimeOfDay> onPicked,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, requiredField: true),
        InkWell(
          onTap: () async {
            final picked = await showTimePicker(
              context: context,
              initialTime: value,
            );
            if (picked != null) onPicked(picked);
          },
          child: InputDecorator(
            decoration: _inputDecoration(
              suffixIcon: const Icon(Icons.access_time, size: 18),
            ),
            child: Text(
              value.format(context),
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({String? hint, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      suffixIcon: suffixIcon,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.PRIMARY, width: 1.5),
      ),
    );
  }
}
