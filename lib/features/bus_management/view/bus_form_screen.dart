import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/app_constants.dart';
import '../../../data/models/bus_model.dart';
import '../../../data/models/staff_model.dart';
import '../../staff_management/viewmodel/staff_management_viewmodel.dart';
import '../viewmodel/bus_management_viewmodel.dart';

class BusFormScreen extends ConsumerStatefulWidget {
  final BusModel? bus;

  const BusFormScreen({super.key, this.bus});

  bool get isEdit => bus != null;

  @override
  ConsumerState<BusFormScreen> createState() => _BusFormScreenState();
}

class _BusFormScreenState extends ConsumerState<BusFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateFormat = DateFormat('dd-MMM-yyyy');

  // Settings controllers
  late final TextEditingController _vehicleNameCtrl;
  late final TextEditingController _registrationNumberCtrl;
  late final TextEditingController _vehicleTypeCtrl;
  late final TextEditingController _seatCapacityCtrl;
  late final TextEditingController _speedLimitCtrl;
  String? _trackerDeviceId;

  // Additional Info
  late bool _schoolOwnVehicle;
  late bool _cctv;
  late bool _busBranding;
  late final TextEditingController _engineNumberCtrl;
  late final TextEditingController _modelNameCtrl;
  late final TextEditingController _makeYearCtrl;
  late final TextEditingController _chassisNumberCtrl;

  DateTime? _insuranceStart;
  DateTime? _insuranceEnd;
  DateTime? _permitStart;
  DateTime? _permitEnd;
  DateTime? _taxStart;
  DateTime? _taxEnd;
  DateTime? _schoolPermitStart;
  DateTime? _schoolPermitEnd;
  DateTime? _fitnessStart;
  DateTime? _fitnessEnd;
  DateTime? _emissionStart;
  DateTime? _emissionEnd;
  DateTime? _fireExtinguisherStart;
  DateTime? _fireExtinguisherEnd;
  DateTime? _firstAidBoxStart;
  DateTime? _firstAidBoxEnd;
  DateTime? _nextInspectionDate;

  String? _fuelTypeId;
  String? _driverId;
  String? _caretakerId;
  String? _secondaryCaretakerId;
  late final TextEditingController _odometerCtrl;

  // Child Safety & Home Depot Settings
  late final TextEditingController _safetyTimerCtrl;
  late final TextEditingController _geofenceRadiusCtrl;
  late final TextEditingController _depotAddressCtrl;
  late final TextEditingController _depotLatCtrl;
  late final TextEditingController _depotLngCtrl;

  // Optional sections
  bool _fuelExpensesExpanded = true;
  late List<_FuelExpenseControllers> _fuelExpenseRows;
  late List<BusDocumentEntry> _documents;

  @override
  void initState() {
    super.initState();
    final b = widget.bus;

    _vehicleNameCtrl = TextEditingController(text: b?.vehicleName ?? '');
    _registrationNumberCtrl =
        TextEditingController(text: b?.registrationNumber ?? '');
    _vehicleTypeCtrl = TextEditingController(text: b?.vehicleType ?? '');
    _seatCapacityCtrl =
        TextEditingController(text: b?.seatCapacity?.toString() ?? '');
    _speedLimitCtrl =
        TextEditingController(text: b?.speedLimit?.toString() ?? '');
    _trackerDeviceId = b?.trackerDeviceId;

    _schoolOwnVehicle = b?.schoolOwnVehicle ?? false;
    _cctv = b?.cctv ?? false;
    _busBranding = b?.busBranding ?? false;
    _engineNumberCtrl = TextEditingController(text: b?.engineNumber ?? '');
    _modelNameCtrl =
        TextEditingController(text: b?.modelNameAndNumber ?? '');
    _makeYearCtrl =
        TextEditingController(text: b?.makeYear?.toString() ?? '');
    _chassisNumberCtrl = TextEditingController(text: b?.chassisNumber ?? '');

    _insuranceStart = b?.insuranceStartDate;
    _insuranceEnd = b?.insuranceEndDate;
    _permitStart = b?.permitStartDate;
    _permitEnd = b?.permitEndDate;
    _taxStart = b?.taxStartDate;
    _taxEnd = b?.taxEndDate;
    _schoolPermitStart = b?.schoolPermitStartDate;
    _schoolPermitEnd = b?.schoolPermitEndDate;
    _fitnessStart = b?.fitnessCertificateStartDate;
    _fitnessEnd = b?.fitnessCertificateEndDate;
    _emissionStart = b?.emissionStartDate;
    _emissionEnd = b?.emissionEndDate;
    _fireExtinguisherStart = b?.fireExtinguisherStartDate;
    _fireExtinguisherEnd = b?.fireExtinguisherEndDate;
    _firstAidBoxStart = b?.firstAidBoxStartDate;
    _firstAidBoxEnd = b?.firstAidBoxEndDate;
    _nextInspectionDate = b?.nextInspectionDate;

    _fuelTypeId = b?.fuelTypeId;
    _driverId = b?.driverId;
    _caretakerId = b?.caretakerId;
    _secondaryCaretakerId = b?.secondaryCaretakerId;
    _odometerCtrl = TextEditingController(text: b?.odometerReading ?? '');

    _safetyTimerCtrl = TextEditingController(
      text: b?.childSafetyCheckTimerMinutes?.toString() ?? '',
    );
    _geofenceRadiusCtrl = TextEditingController(
      text: b?.depotGeofenceRadiusMeters?.toString() ?? '100',
    );
    _depotAddressCtrl =
        TextEditingController(text: b?.depotNameOrAddress ?? '');
    _depotLatCtrl =
        TextEditingController(text: b?.depotLatitude?.toString() ?? '');
    _depotLngCtrl =
        TextEditingController(text: b?.depotLongitude?.toString() ?? '');

    _fuelExpenseRows = (b?.fuelExpenses ?? const [])
        .map(_FuelExpenseControllers.fromEntry)
        .toList();
    _documents = List.of(b?.documents ?? const []);
  }

  @override
  void dispose() {
    _vehicleNameCtrl.dispose();
    _registrationNumberCtrl.dispose();
    _vehicleTypeCtrl.dispose();
    _seatCapacityCtrl.dispose();
    _speedLimitCtrl.dispose();
    _engineNumberCtrl.dispose();
    _modelNameCtrl.dispose();
    _makeYearCtrl.dispose();
    _chassisNumberCtrl.dispose();
    _odometerCtrl.dispose();
    _safetyTimerCtrl.dispose();
    _geofenceRadiusCtrl.dispose();
    _depotAddressCtrl.dispose();
    _depotLatCtrl.dispose();
    _depotLngCtrl.dispose();
    for (final row in _fuelExpenseRows) {
      row.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate({
    required DateTime? current,
    required ValueChanged<DateTime> onSelected,
  }) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? now,
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => onSelected(picked));
    }
  }

  Future<void> _pickMakeYear() async {
    final currentYear = int.tryParse(_makeYearCtrl.text) ?? DateTime.now().year;
    int selectedYear = currentYear;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Make Year'),
        content: SizedBox(
          width: 300,
          height: 300,
          child: YearPicker(
            firstDate: DateTime(1990),
            lastDate: DateTime(DateTime.now().year + 2),
            selectedDate: DateTime(selectedYear),
            onChanged: (date) {
              setState(() => _makeYearCtrl.text = date.year.toString());
              Navigator.pop(ctx);
            },
          ),
        ),
      ),
    );
  }

  void _addFuelExpenseRow() {
    setState(() {
      _fuelExpensesExpanded = true;
      _fuelExpenseRows.add(
        _FuelExpenseControllers(
          id: 'fuel_${DateTime.now().millisecondsSinceEpoch}',
          expenseDate: DateTime.now(),
        ),
      );
    });
  }

  void _removeFuelExpenseRow(int index) {
    setState(() {
      final removed = _fuelExpenseRows.removeAt(index);
      removed.dispose();
    });
  }

  Future<void> _addMockDocument() async {
    final nameCtrl = TextEditingController();
    final added = await showDialog<BusDocumentEntry>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Document'),
        content: TextField(
          controller: nameCtrl,
          decoration: const InputDecoration(
            labelText: 'Document Name',
            hintText: 'e.g. Registration_Certificate.pdf',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) return;
              Navigator.pop(
                ctx,
                BusDocumentEntry(
                  id: 'doc_${DateTime.now().millisecondsSinceEpoch}',
                  fileName: name,
                ),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );

    if (added != null) {
      setState(() => _documents.add(added));
    }
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all mandatory fields (*)')),
      );
      return;
    }

    final model = BusModel(
      id: widget.bus?.id ?? '',
      vehicleName: _vehicleNameCtrl.text.trim(),
      registrationNumber: _registrationNumberCtrl.text.trim(),
      vehicleType: _vehicleTypeCtrl.text.trim(),
      seatCapacity: int.tryParse(_seatCapacityCtrl.text.trim()),
      speedLimit: int.tryParse(_speedLimitCtrl.text.trim()),
      trackerDeviceId: _trackerDeviceId,
      schoolOwnVehicle: _schoolOwnVehicle,
      cctv: _cctv,
      busBranding: _busBranding,
      engineNumber: _engineNumberCtrl.text.trim(),
      modelNameAndNumber: _modelNameCtrl.text.trim().isEmpty
          ? null
          : _modelNameCtrl.text.trim(),
      makeYear: int.tryParse(_makeYearCtrl.text.trim()),
      chassisNumber: _chassisNumberCtrl.text.trim(),
      insuranceStartDate: _insuranceStart,
      insuranceEndDate: _insuranceEnd,
      permitStartDate: _permitStart,
      permitEndDate: _permitEnd,
      taxStartDate: _taxStart,
      taxEndDate: _taxEnd,
      schoolPermitStartDate: _schoolPermitStart,
      schoolPermitEndDate: _schoolPermitEnd,
      fitnessCertificateStartDate: _fitnessStart,
      fitnessCertificateEndDate: _fitnessEnd,
      emissionStartDate: _emissionStart,
      emissionEndDate: _emissionEnd,
      fireExtinguisherStartDate: _fireExtinguisherStart,
      fireExtinguisherEndDate: _fireExtinguisherEnd,
      firstAidBoxStartDate: _firstAidBoxStart,
      firstAidBoxEndDate: _firstAidBoxEnd,
      nextInspectionDate: _nextInspectionDate,
      fuelTypeId: _fuelTypeId,
      driverId: _driverId,
      caretakerId: _caretakerId,
      secondaryCaretakerId: _secondaryCaretakerId,
      odometerReading:
          _odometerCtrl.text.trim().isEmpty ? null : _odometerCtrl.text.trim(),
      childSafetyCheckTimerMinutes:
          int.tryParse(_safetyTimerCtrl.text.trim()),
      depotGeofenceRadiusMeters:
          int.tryParse(_geofenceRadiusCtrl.text.trim()),
      depotNameOrAddress: _depotAddressCtrl.text.trim().isEmpty
          ? null
          : _depotAddressCtrl.text.trim(),
      depotLatitude: double.tryParse(_depotLatCtrl.text.trim()),
      depotLongitude: double.tryParse(_depotLngCtrl.text.trim()),
      fuelExpenses: _fuelExpenseRows.map((r) => r.toEntry()).toList(),
      documents: _documents,
    );

    final ok = await ref
        .read(busManagementViewModelProvider.notifier)
        .saveBus(model, isEdit: widget.isEdit);

    if (!mounted) return;
    if (ok) {
      context.pop();
    } else {
      final err = ref.read(busManagementViewModelProvider).errorMessage;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err ?? 'Failed to save bus')),
      );
    }
  }

  Future<void> _onDelete() async {
    final bus = widget.bus;
    if (bus == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Bus'),
        content: Text('Are you sure you want to delete ${bus.vehicleName}?'),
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
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    final ok = await ref
        .read(busManagementViewModelProvider.notifier)
        .deleteBus(bus.id);
    if (!mounted) return;
    if (ok) {
      context.pop();
    } else {
      final err = ref.read(busManagementViewModelProvider).errorMessage;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err ?? 'Failed to delete bus')),
      );
    }
  }

  List<BusLookupOption> _buildStaffOptions({
    required List<StaffSummary> activeStaff,
    required StaffManagementState staffState,
    required String? selectedId,
  }) {
    final options = activeStaff
        .map((m) => BusLookupOption(id: m.id, name: m.fullName))
        .toList();
    if (selectedId != null && !options.any((o) => o.id == selectedId)) {
      final existing = staffState.findById(selectedId);
      if (existing != null) {
        options.add(
          BusLookupOption(
            id: existing.id,
            name: existing.isActive
                ? existing.fullName
                : '${existing.fullName} (Disabled)',
          ),
        );
      }
    }
    return options;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(busManagementViewModelProvider);
    final staffState = ref.watch(staffManagementViewModelProvider);
    final driverOptions = _buildStaffOptions(
      activeStaff: staffState.activeDrivers,
      staffState: staffState,
      selectedId: _driverId,
    );
    final caretakerOptions = _buildStaffOptions(
      activeStaff: staffState.activeCaretakers,
      staffState: staffState,
      selectedId: _caretakerId,
    );
    final secondaryCaretakerOptions = _buildStaffOptions(
      activeStaff: staffState.activeCaretakers,
      staffState: staffState,
      selectedId: _secondaryCaretakerId,
    );

    final isAssignedToRoute = widget.isEdit &&
        state.buses.any(
          (b) => b.id == widget.bus!.id && b.isAssignedToRoute,
        );
    final canDelete = widget.isEdit &&
        state.buses.any((b) => b.id == widget.bus!.id) &&
        !isAssignedToRoute;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(widget.isEdit ? 'Edit Bus' : 'Add Bus'),
        actions: [
          if (canDelete)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete Bus',
              onPressed: state.isSaving ? null : _onDelete,
            ),
        ],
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
                    title: 'SETTINGS',
                    children: [
                      _buildTextField(
                        label: 'Vehicle Name',
                        controller: _vehicleNameCtrl,
                        requiredField: true,
                        hint: 'e.g. BUS - 101',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Registration Number',
                        controller: _registrationNumberCtrl,
                        requiredField: true,
                        hint: 'e.g. CH 48291',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Vehicle Type',
                        controller: _vehicleTypeCtrl,
                        requiredField: true,
                        hint: 'e.g. School Bus',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Seat Capacity',
                        controller: _seatCapacityCtrl,
                        requiredField: true,
                        keyboardType: TextInputType.number,
                        hint: 'e.g. 50',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Speed Limit',
                        controller: _speedLimitCtrl,
                        keyboardType: TextInputType.number,
                        hint: 'e.g. 50',
                      ),
                      const SizedBox(height: 14),
                      _buildDropdown(
                        label: 'Tracker Device Id',
                        value: _trackerDeviceId,
                        options: state.trackerDevices,
                        onChanged: (v) => setState(() => _trackerDeviceId = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSectionCard(
                    title: 'ADDITIONAL INFO',
                    children: [
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        dense: true,
                        title: const Text('School Own Vehicle'),
                        value: _schoolOwnVehicle,
                        onChanged: (v) =>
                            setState(() => _schoolOwnVehicle = v ?? false),
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        dense: true,
                        title: const Text('CCTV'),
                        value: _cctv,
                        onChanged: (v) => setState(() => _cctv = v ?? false),
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        dense: true,
                        title: const Text('Bus Branding'),
                        value: _busBranding,
                        onChanged: (v) =>
                            setState(() => _busBranding = v ?? false),
                      ),
                      const SizedBox(height: 10),
                      _buildTextField(
                        label: 'Engine Number',
                        controller: _engineNumberCtrl,
                        requiredField: true,
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Model Name And Number',
                        controller: _modelNameCtrl,
                      ),
                      const SizedBox(height: 14),
                      _buildYearField(),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Chassis Number or VIN Number',
                        controller: _chassisNumberCtrl,
                        requiredField: true,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Insurance Start Date',
                        value: _insuranceStart,
                        onSelected: (d) => _insuranceStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Insurance End Date',
                        value: _insuranceEnd,
                        onSelected: (d) => _insuranceEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Permit Start Date',
                        value: _permitStart,
                        onSelected: (d) => _permitStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Permit End Date',
                        value: _permitEnd,
                        onSelected: (d) => _permitEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Tax Start Date',
                        value: _taxStart,
                        onSelected: (d) => _taxStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Tax End Date',
                        value: _taxEnd,
                        onSelected: (d) => _taxEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'School Permit Start Date',
                        value: _schoolPermitStart,
                        onSelected: (d) => _schoolPermitStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'School Permit End Date',
                        value: _schoolPermitEnd,
                        onSelected: (d) => _schoolPermitEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Fitness Certificate Start Date',
                        value: _fitnessStart,
                        onSelected: (d) => _fitnessStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Fitness Certificate End Date',
                        value: _fitnessEnd,
                        onSelected: (d) => _fitnessEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Emission Start Date',
                        value: _emissionStart,
                        onSelected: (d) => _emissionStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Emission End Date',
                        value: _emissionEnd,
                        onSelected: (d) => _emissionEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Fire Extinguisher Start Date',
                        value: _fireExtinguisherStart,
                        onSelected: (d) => _fireExtinguisherStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Fire Extinguisher End Date',
                        value: _fireExtinguisherEnd,
                        onSelected: (d) => _fireExtinguisherEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'First Aid Box Start Date',
                        value: _firstAidBoxStart,
                        onSelected: (d) => _firstAidBoxStart = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'First Aid Box End Date',
                        value: _firstAidBoxEnd,
                        onSelected: (d) => _firstAidBoxEnd = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Vehicle Next Inspection Date',
                        value: _nextInspectionDate,
                        onSelected: (d) => _nextInspectionDate = d,
                      ),
                      const SizedBox(height: 14),
                      _buildDropdown(
                        label: 'Fuel Type',
                        value: _fuelTypeId,
                        options: state.fuelTypes,
                        onChanged: (v) => setState(() => _fuelTypeId = v),
                      ),
                      const SizedBox(height: 14),
                      _buildDropdown(
                        label: 'Select Driver',
                        value: _driverId,
                        options: driverOptions,
                        allowClear: true,
                        onChanged: (v) => setState(() => _driverId = v),
                      ),
                      const SizedBox(height: 14),
                      _buildDropdown(
                        label: 'Select Caretaker',
                        value: _caretakerId,
                        options: caretakerOptions,
                        allowClear: true,
                        onChanged: (v) => setState(() => _caretakerId = v),
                      ),
                      const SizedBox(height: 14),
                      _buildDropdown(
                        label: 'Select Secondary Caretaker',
                        value: _secondaryCaretakerId,
                        options: secondaryCaretakerOptions,
                        allowClear: true,
                        onChanged: (v) =>
                            setState(() => _secondaryCaretakerId = v),
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Odometer Reading',
                        controller: _odometerCtrl,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSectionCard(
                    title: 'CHILD SAFETY & HOME DEPOT SETTINGS',
                    children: [
                      _buildTextField(
                        label: 'Child Safety Check Timer (Minutes)',
                        controller: _safetyTimerCtrl,
                        keyboardType: TextInputType.number,
                        hint: '10 (Default)',
                        suffixText: 'minutes',
                        helperText:
                            'Grace period after trip end before supervisor alert triggers. (Leave empty to use branch default 10 mins).',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Depot Geofence Radius (Meters)',
                        controller: _geofenceRadiusCtrl,
                        keyboardType: TextInputType.number,
                        hint: '100',
                        suffixText: 'meters',
                        helperText:
                            'Distance from depot center to automatically trigger arrival inspection (Default: 100m).',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Depot Name / Parking Yard Address',
                        controller: _depotAddressCtrl,
                        hint: 'e.g. South Campus Terminal, Bay 4',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Depot Latitude',
                        controller: _depotLatCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        hint: 'e.g. 18.5204',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Depot Longitude',
                        controller: _depotLngCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        hint: 'e.g. 73.8567',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildFuelExpensesSection(),
                  const SizedBox(height: 16),
                  _buildDocumentsSection(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
          _buildBottomBar(state.isSaving),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 14),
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

  InputDecoration _inputDecoration({
    String? hint,
    String? suffixText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      suffixText: suffixText,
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

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool requiredField = false,
    String? hint,
    String? suffixText,
    String? helperText,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, requiredField: requiredField),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: _inputDecoration(hint: hint, suffixText: suffixText),
          validator: requiredField
              ? (val) {
                  if (val == null || val.trim().isEmpty) {
                    return '$label is required';
                  }
                  return null;
                }
              : null,
        ),
        if (helperText != null) ...[
          const SizedBox(height: 4),
          Text(
            helperText,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ],
    );
  }

  Widget _buildYearField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Make Year'),
        TextFormField(
          controller: _makeYearCtrl,
          readOnly: true,
          onTap: _pickMakeYear,
          decoration: _inputDecoration(
            hint: 'yyyy',
            suffixIcon: IconButton(
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              onPressed: _pickMakeYear,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? value,
    required ValueChanged<DateTime> onSelected,
  }) {
    final text = value != null ? _dateFormat.format(value) : '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        InkWell(
          onTap: () => _pickDate(current: value, onSelected: onSelected),
          child: InputDecorator(
            decoration: _inputDecoration(
              hint: 'dd-mmm-yyyy',
              suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
            ),
            child: Text(
              text.isEmpty ? 'dd-mmm-yyyy' : text,
              style: TextStyle(
                fontSize: 14,
                color: text.isEmpty ? Colors.grey.shade500 : Colors.black87,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<BusLookupOption> options,
    required ValueChanged<String?> onChanged,
    bool allowClear = false,
  }) {
    final hasMatch = value != null && options.any((o) => o.id == value);
    final effectiveValue = hasMatch ? value : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        DropdownButtonFormField<String?>(
          value: effectiveValue,
          isExpanded: true,
          decoration: _inputDecoration(),
          hint: const Text('-- Select --'),
          items: [
            if (allowClear)
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('-- Select --'),
              ),
            ...options.map(
              (o) => DropdownMenuItem<String?>(
                value: o.id,
                child: Text(o.name),
              ),
            ),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildFuelExpensesSection() {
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
              InkWell(
                onTap: () => setState(
                    () => _fuelExpensesExpanded = !_fuelExpensesExpanded),
                child: Row(
                  children: [
                    Icon(
                      _fuelExpensesExpanded
                          ? Icons.keyboard_arrow_down
                          : Icons.keyboard_arrow_right,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'FUEL EXPENSES',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _addFuelExpenseRow,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add New Entry'),
              ),
            ],
          ),
          if (_fuelExpensesExpanded) ...[
            const SizedBox(height: 8),
            if (_fuelExpenseRows.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade100),
                ),
                child: Text(
                  'No fuel expense entries. Click "Add New Entry" to add one.',
                  style: TextStyle(color: Colors.blue.shade700, fontSize: 13),
                ),
              )
            else
              ...List.generate(_fuelExpenseRows.length, (index) {
                final row = _fuelExpenseRows[index];
                return Container(
                  margin: EdgeInsets.only(top: index == 0 ? 0 : 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Expense Date', requiredField: true),
                      InkWell(
                        onTap: () => _pickDate(
                          current: row.expenseDate,
                          onSelected: (d) => row.expenseDate = d,
                        ),
                        child: InputDecorator(
                          decoration: _inputDecoration(
                            suffixIcon: const Icon(
                              Icons.calendar_today_outlined,
                              size: 18,
                            ),
                          ),
                          child: Text(
                            _dateFormat.format(row.expenseDate),
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTextField(
                        label: 'Bill No',
                        controller: row.billNoCtrl,
                      ),
                      const SizedBox(height: 12),
                      _buildTextField(
                        label: 'Current Reading',
                        controller: row.currentReadingCtrl,
                        requiredField: true,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTextField(
                        label: 'Quantity (in Litres)',
                        controller: row.quantityCtrl,
                        requiredField: true,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTextField(
                        label: 'Rate (per Litre)',
                        controller: row.rateCtrl,
                        requiredField: true,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildTextField(
                        label: 'Remarks',
                        controller: row.remarksCtrl,
                        hint: 'Optional notes...',
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          onPressed: () => _removeFuelExpenseRow(index),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.ERROR,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.delete_outline, size: 18),
                          label: const Text('Delete'),
                        ),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ],
      ),
    );
  }

  Widget _buildDocumentsSection() {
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
              const Text(
                'DOCUMENTS',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: _addMockDocument,
                icon: const Icon(Icons.upload_file, size: 18),
                label: const Text('Upload Files'),
              ),
            ],
          ),
          if (_documents.isNotEmpty) ...[
            const SizedBox(height: 8),
            ..._documents.map(
              (doc) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.insert_drive_file_outlined, size: 20),
                title: Text(doc.fileName),
                trailing: IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () => setState(() => _documents.remove(doc)),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBottomBar(bool isSaving) {
    return Container(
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
    );
  }
}

class _FuelExpenseControllers {
  final String id;
  DateTime expenseDate;
  final TextEditingController billNoCtrl;
  final TextEditingController currentReadingCtrl;
  final TextEditingController quantityCtrl;
  final TextEditingController rateCtrl;
  final TextEditingController remarksCtrl;

  _FuelExpenseControllers({
    required this.id,
    required this.expenseDate,
    String? billNo,
    String? currentReading,
    String? quantity,
    String? rate,
    String? remarks,
  })  : billNoCtrl = TextEditingController(text: billNo ?? ''),
        currentReadingCtrl = TextEditingController(text: currentReading ?? ''),
        quantityCtrl = TextEditingController(text: quantity ?? ''),
        rateCtrl = TextEditingController(text: rate ?? ''),
        remarksCtrl = TextEditingController(text: remarks ?? '');

  factory _FuelExpenseControllers.fromEntry(FuelExpenseEntry entry) {
    return _FuelExpenseControllers(
      id: entry.id,
      expenseDate: entry.expenseDate,
      billNo: entry.billNo,
      currentReading: entry.currentReading,
      quantity: entry.quantityInLitres.toString(),
      rate: entry.ratePerLitre.toString(),
      remarks: entry.remarks,
    );
  }

  FuelExpenseEntry toEntry() {
    return FuelExpenseEntry(
      id: id,
      expenseDate: expenseDate,
      billNo: billNoCtrl.text.trim().isEmpty ? null : billNoCtrl.text.trim(),
      currentReading: currentReadingCtrl.text.trim(),
      quantityInLitres: double.tryParse(quantityCtrl.text.trim()) ?? 0,
      ratePerLitre: double.tryParse(rateCtrl.text.trim()) ?? 0,
      remarks:
          remarksCtrl.text.trim().isEmpty ? null : remarksCtrl.text.trim(),
    );
  }

  void dispose() {
    billNoCtrl.dispose();
    currentReadingCtrl.dispose();
    quantityCtrl.dispose();
    rateCtrl.dispose();
    remarksCtrl.dispose();
  }
}
