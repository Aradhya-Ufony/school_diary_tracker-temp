import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/utils/app_constants.dart';
import '../../../data/models/staff_model.dart';
import '../viewmodel/staff_management_viewmodel.dart';

class StaffFormScreen extends ConsumerStatefulWidget {
  final StaffRole role;
  final StaffMember? member;

  const StaffFormScreen({
    super.key,
    required this.role,
    this.member,
  });

  bool get isEdit => member != null;
  bool get isDriver => role == StaffRole.driver;

  @override
  ConsumerState<StaffFormScreen> createState() => _StaffFormScreenState();
}

class _StaffFormScreenState extends ConsumerState<StaffFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dateFormat = DateFormat('dd-MMM-yyyy');

  // Identity & Profile
  late final TextEditingController _firstNameCtrl;
  late final TextEditingController _middleNameCtrl;
  late final TextEditingController _lastNameCtrl;
  late String _gender;
  DateTime? _dateOfBirth;

  // Address & Nationality
  late final TextEditingController _addressCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _stateCtrl;
  late final TextEditingController _countryCtrl;
  late final TextEditingController _zipCtrl;
  late String _nationality;

  // Login & Contact
  late String _loginMethod;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _passwordCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _altPhoneCtrl;

  // Compliance & License (Driver only)
  DateTime? _fitnessValidTill;
  late bool _backgroundVerificationDone;
  late bool _cdlClassification;
  late final TextEditingController _cdlEndorsementsCtrl;
  DateTime? _backgroundCheckDate;
  DateTime? _fingerprintClearanceDate;
  late final TextEditingController _licenseAreaCtrl;
  late final TextEditingController _internalNoCtrl;
  late final TextEditingController _licenseTypeCtrl;
  late final TextEditingController _licenseNumberCtrl;
  DateTime? _licenseIssueDate;
  DateTime? _licenseExpiryDate;

  // Employment, Bank & Personal Details (collapsed by default)
  bool _employmentExpanded = false;
  DateTime? _joiningDate;
  late final TextEditingController _experienceCtrl;
  late final TextEditingController _employeeCodeCtrl;
  String? _staffBankName;
  String? _schoolBankName;
  late final TextEditingController _bankAccountCtrl;
  late final TextEditingController _ifscCtrl;
  late final TextEditingController _pfNumberCtrl;
  String? _staffCategory;
  late final TextEditingController _biometricIdCtrl;
  late final TextEditingController _aadharCtrl;
  late final TextEditingController _panCtrl;
  late final TextEditingController _fatherNameCtrl;
  late final TextEditingController _husbandNameCtrl;

  // Documents
  late List<StaffDocumentEntry> _documents;

  @override
  void initState() {
    super.initState();
    final m = widget.member;

    _firstNameCtrl = TextEditingController(text: m?.firstName ?? '');
    _middleNameCtrl = TextEditingController(text: m?.middleName ?? '');
    _lastNameCtrl = TextEditingController(text: m?.lastName ?? '');
    _gender = m?.gender ?? kStaffGenders.first;
    _dateOfBirth = m?.dateOfBirth;

    _addressCtrl = TextEditingController(text: m?.address ?? '');
    _cityCtrl = TextEditingController(text: m?.city ?? '');
    _stateCtrl = TextEditingController(text: m?.state ?? '');
    _countryCtrl = TextEditingController(text: m?.country ?? '');
    _zipCtrl = TextEditingController(text: m?.zip ?? '');
    _nationality = m?.nationality ?? kStaffNationalities.first;

    _loginMethod = m?.loginMethod ?? kStaffLoginMethods.first;
    _emailCtrl = TextEditingController(text: m?.email ?? '');
    _passwordCtrl = TextEditingController();
    _phoneCtrl = TextEditingController(text: m?.phone ?? '');
    _altPhoneCtrl = TextEditingController(text: m?.alternatePhone ?? '');

    _fitnessValidTill = m?.fitnessValidTill;
    _backgroundVerificationDone = m?.backgroundVerificationDone ?? false;
    _cdlClassification = m?.cdlClassification ?? false;
    _cdlEndorsementsCtrl =
        TextEditingController(text: m?.cdlEndorsements ?? '');
    _backgroundCheckDate = m?.backgroundCheckDate;
    _fingerprintClearanceDate = m?.fingerprintClearanceDate;
    _licenseAreaCtrl = TextEditingController(text: m?.licenseArea ?? '');
    _internalNoCtrl = TextEditingController(text: m?.internalNo ?? '');
    _licenseTypeCtrl = TextEditingController(text: m?.licenseType ?? '');
    _licenseNumberCtrl = TextEditingController(text: m?.licenseNumber ?? '');
    _licenseIssueDate = m?.licenseIssueDate;
    _licenseExpiryDate = m?.licenseExpiryDate;

    _joiningDate = m?.joiningDate;
    _experienceCtrl =
        TextEditingController(text: (m?.experienceYears ?? 0).toString());
    _employeeCodeCtrl = TextEditingController(text: m?.employeeCode ?? '');
    _staffBankName = m?.staffBankName;
    _schoolBankName = m?.schoolBankName;
    _bankAccountCtrl = TextEditingController(text: m?.bankAccountNumber ?? '');
    _ifscCtrl = TextEditingController(text: m?.ifscCode ?? '');
    _pfNumberCtrl = TextEditingController(text: m?.pfNumber ?? '');
    _staffCategory = m?.staffCategory;
    _biometricIdCtrl = TextEditingController(text: m?.biometricId ?? '');
    _aadharCtrl = TextEditingController(text: m?.aadharNumber ?? '');
    _panCtrl = TextEditingController(text: m?.panNumber ?? '');
    _fatherNameCtrl = TextEditingController(text: m?.fatherName ?? '');
    _husbandNameCtrl = TextEditingController(text: m?.husbandName ?? '');

    _documents = List.of(m?.documents ?? const []);
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _middleNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _countryCtrl.dispose();
    _zipCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _phoneCtrl.dispose();
    _altPhoneCtrl.dispose();
    _cdlEndorsementsCtrl.dispose();
    _licenseAreaCtrl.dispose();
    _internalNoCtrl.dispose();
    _licenseTypeCtrl.dispose();
    _licenseNumberCtrl.dispose();
    _experienceCtrl.dispose();
    _employeeCodeCtrl.dispose();
    _bankAccountCtrl.dispose();
    _ifscCtrl.dispose();
    _pfNumberCtrl.dispose();
    _biometricIdCtrl.dispose();
    _aadharCtrl.dispose();
    _panCtrl.dispose();
    _fatherNameCtrl.dispose();
    _husbandNameCtrl.dispose();
    super.dispose();
  }

  String? _nullIfEmpty(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  Future<void> _pickDate({
    required DateTime? current,
    required ValueChanged<DateTime> onSelected,
    DateTime? lastDate,
  }) async {
    final now = DateTime.now();
    final effectiveLast = lastDate ?? DateTime(2100);
    final initial = current != null
        ? (current.isAfter(effectiveLast) ? effectiveLast : current)
        : (now.isAfter(effectiveLast) ? effectiveLast : now);

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1940),
      lastDate: effectiveLast,
    );
    if (picked != null) {
      setState(() => onSelected(picked));
    }
  }

  void _generateBiometricId() {
    final random = Random();
    final code = 100000 + random.nextInt(900000);
    setState(() => _biometricIdCtrl.text = code.toString());
  }

  Future<void> _showUploadDocumentDialog() async {
    final types = StaffDocumentTypeX.forRole(widget.role);
    StaffDocumentType selectedType = types.first;
    final fileNameCtrl = TextEditingController();

    final added = await showDialog<StaffDocumentEntry>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Upload Document'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<StaffDocumentType>(
                value: selectedType,
                isExpanded: true,
                decoration: _inputDecoration(),
                items: types
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(t.label),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => selectedType = v);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: fileNameCtrl,
                decoration: _inputDecoration(hint: 'File name (e.g. doc.pdf)'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'),
            ),
            ElevatedButton(
              onPressed: () {
                final name = fileNameCtrl.text.trim();
                if (name.isEmpty) return;
                Navigator.pop(
                  ctx,
                  StaffDocumentEntry(
                    id: 'doc_${DateTime.now().millisecondsSinceEpoch}',
                    type: selectedType,
                    fileName: name,
                  ),
                );
              },
              child: const Text('Save changes'),
            ),
          ],
        ),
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

    if (_dateOfBirth == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Date Of Birth is required')),
      );
      return;
    }

    if (widget.isDriver &&
        _licenseIssueDate != null &&
        _licenseExpiryDate != null &&
        _licenseIssueDate!.isAfter(_licenseExpiryDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('License Issue Date cannot be after Expiry Date'),
        ),
      );
      return;
    }

    final member = StaffMember(
      id: widget.member?.id ?? '',
      role: widget.role,
      isActive: widget.member?.isActive ?? true,
      firstName: _firstNameCtrl.text.trim(),
      middleName: _nullIfEmpty(_middleNameCtrl),
      lastName: _nullIfEmpty(_lastNameCtrl),
      gender: _gender,
      dateOfBirth: _dateOfBirth,
      address: _nullIfEmpty(_addressCtrl),
      city: _nullIfEmpty(_cityCtrl),
      state: widget.isDriver ? null : _nullIfEmpty(_stateCtrl),
      country: widget.isDriver ? null : _nullIfEmpty(_countryCtrl),
      zip: widget.isDriver ? null : _nullIfEmpty(_zipCtrl),
      nationality: widget.isDriver ? _nationality : null,
      loginMethod: _loginMethod,
      email: _nullIfEmpty(_emailCtrl),
      phone: _nullIfEmpty(_phoneCtrl),
      alternatePhone: _nullIfEmpty(_altPhoneCtrl),
      fitnessValidTill: widget.isDriver ? _fitnessValidTill : null,
      backgroundVerificationDone:
          widget.isDriver ? _backgroundVerificationDone : false,
      cdlClassification: widget.isDriver ? _cdlClassification : false,
      cdlEndorsements:
          widget.isDriver ? _nullIfEmpty(_cdlEndorsementsCtrl) : null,
      backgroundCheckDate: widget.isDriver ? _backgroundCheckDate : null,
      fingerprintClearanceDate:
          widget.isDriver ? _fingerprintClearanceDate : null,
      licenseArea: widget.isDriver ? _nullIfEmpty(_licenseAreaCtrl) : null,
      internalNo: widget.isDriver ? _nullIfEmpty(_internalNoCtrl) : null,
      licenseType: widget.isDriver ? _nullIfEmpty(_licenseTypeCtrl) : null,
      licenseNumber: widget.isDriver ? _nullIfEmpty(_licenseNumberCtrl) : null,
      licenseIssueDate: widget.isDriver ? _licenseIssueDate : null,
      licenseExpiryDate: widget.isDriver ? _licenseExpiryDate : null,
      joiningDate: _joiningDate,
      experienceYears:
          widget.isDriver ? (int.tryParse(_experienceCtrl.text.trim()) ?? 0) : 0,
      employeeCode: _nullIfEmpty(_employeeCodeCtrl),
      staffBankName: _staffBankName,
      schoolBankName: _schoolBankName,
      bankAccountNumber: _nullIfEmpty(_bankAccountCtrl),
      ifscCode: _nullIfEmpty(_ifscCtrl),
      pfNumber: _nullIfEmpty(_pfNumberCtrl),
      staffCategory: _staffCategory,
      biometricId: _nullIfEmpty(_biometricIdCtrl),
      aadharNumber: _nullIfEmpty(_aadharCtrl),
      panNumber: _nullIfEmpty(_panCtrl),
      fatherName: _nullIfEmpty(_fatherNameCtrl),
      husbandName: _nullIfEmpty(_husbandNameCtrl),
      documents: _documents,
    );

    final ok = await ref
        .read(staffManagementViewModelProvider.notifier)
        .saveStaff(
          member,
          isEdit: widget.isEdit,
          password: widget.isEdit ? null : _passwordCtrl.text.trim(),
        );

    if (!mounted) return;
    if (ok) {
      context.pop();
    } else {
      final err = ref.read(staffManagementViewModelProvider).errorMessage;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err ?? 'Failed to save staff member')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(staffManagementViewModelProvider);
    final titlePrefix = widget.isEdit ? 'Edit' : 'Add';

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('$titlePrefix ${widget.role.label}'),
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
                    title: 'BASIC INFO',
                    children: [
                      _buildTextField(
                        label: 'First Name',
                        controller: _firstNameCtrl,
                        requiredField: true,
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Middle Name',
                        controller: _middleNameCtrl,
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Last Name',
                        controller: _lastNameCtrl,
                      ),
                      const SizedBox(height: 14),
                      _buildStringDropdown(
                        label: 'Gender',
                        value: _gender,
                        options: kStaffGenders,
                        requiredField: true,
                        onChanged: (v) {
                          if (v != null) setState(() => _gender = v);
                        },
                      ),
                      const SizedBox(height: 14),
                      _buildDateField(
                        label: 'Date Of Birth',
                        value: _dateOfBirth,
                        requiredField: true,
                        lastDate: DateTime.now(),
                        onSelected: (d) => _dateOfBirth = d,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSectionCard(
                    title: 'LOGIN & CONTACT',
                    children: [
                      _buildStringDropdown(
                        label: 'Login Method',
                        value: _loginMethod,
                        options: kStaffLoginMethods,
                        requiredField: true,
                        onChanged: (v) {
                          if (v != null) setState(() => _loginMethod = v);
                        },
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Email',
                        controller: _emailCtrl,
                        requiredField: _loginMethod == 'Email' || widget.isDriver,
                        keyboardType: TextInputType.emailAddress,
                        validator: (val) {
                          final trimmed = (val ?? '').trim();
                          final isReq =
                              _loginMethod == 'Email' || widget.isDriver;
                          if (isReq && trimmed.isEmpty) {
                            return 'Email is required';
                          }
                          if (trimmed.isNotEmpty && !trimmed.contains('@')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      if (!widget.isEdit) ...[
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'Password',
                          controller: _passwordCtrl,
                          requiredField: true,
                          obscureText: true,
                        ),
                      ],
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Phone',
                        controller: _phoneCtrl,
                        requiredField:
                            _loginMethod == 'Phone' || widget.isDriver,
                        keyboardType: TextInputType.phone,
                        hint: 'Enter phone number',
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'Alternate Phone',
                        controller: _altPhoneCtrl,
                        keyboardType: TextInputType.phone,
                        hint: 'Enter alternate phone number',
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSectionCard(
                    title: 'ADDRESS',
                    children: [
                      _buildTextField(
                        label: 'Address',
                        controller: _addressCtrl,
                      ),
                      const SizedBox(height: 14),
                      _buildTextField(
                        label: 'City',
                        controller: _cityCtrl,
                      ),
                      if (widget.isDriver) ...[
                        const SizedBox(height: 14),
                        _buildStringDropdown(
                          label: 'Nationality',
                          value: _nationality,
                          options: kStaffNationalities,
                          requiredField: true,
                          onChanged: (v) {
                            if (v != null) setState(() => _nationality = v);
                          },
                        ),
                      ] else ...[
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'State',
                          controller: _stateCtrl,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'Country',
                          controller: _countryCtrl,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'Zip',
                          controller: _zipCtrl,
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ],
                  ),
                  if (widget.isDriver) ...[
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      title: 'COMPLIANCE & LICENSE',
                      children: [
                        _buildDateField(
                          label: 'Fitness Valid Till',
                          value: _fitnessValidTill,
                          onSelected: (d) => _fitnessValidTill = d,
                        ),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          dense: true,
                          title: const Text('Background Verification Done'),
                          value: _backgroundVerificationDone,
                          onChanged: (v) => setState(
                            () => _backgroundVerificationDone = v ?? false,
                          ),
                        ),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          dense: true,
                          title: const Text(
                            'CDL Classification (Commercial Driver License)',
                          ),
                          value: _cdlClassification,
                          onChanged: (v) => setState(
                            () => _cdlClassification = v ?? false,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildTextField(
                          label: 'CDL Endorsements',
                          controller: _cdlEndorsementsCtrl,
                          hint: 'e.g. Passenger (P), School Bus (S)',
                        ),
                        const SizedBox(height: 14),
                        _buildDateField(
                          label: 'Background Check Date',
                          value: _backgroundCheckDate,
                          onSelected: (d) => _backgroundCheckDate = d,
                        ),
                        const SizedBox(height: 14),
                        _buildDateField(
                          label: 'Fingerprint Clearance Date',
                          value: _fingerprintClearanceDate,
                          onSelected: (d) => _fingerprintClearanceDate = d,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'License Area',
                          controller: _licenseAreaCtrl,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'Internal No',
                          controller: _internalNoCtrl,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'License Type',
                          controller: _licenseTypeCtrl,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          label: 'License Number',
                          controller: _licenseNumberCtrl,
                        ),
                        const SizedBox(height: 14),
                        _buildDateField(
                          label: 'License Issue Date',
                          value: _licenseIssueDate,
                          onSelected: (d) => _licenseIssueDate = d,
                        ),
                        const SizedBox(height: 14),
                        _buildDateField(
                          label: 'License Expiry Date',
                          value: _licenseExpiryDate,
                          onSelected: (d) => _licenseExpiryDate = d,
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  _buildEmploymentSection(),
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

  Widget _buildEmploymentSection() {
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
          InkWell(
            onTap: () =>
                setState(() => _employmentExpanded = !_employmentExpanded),
            child: Row(
              children: [
                Icon(
                  _employmentExpanded
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_right,
                  size: 20,
                ),
                const SizedBox(width: 4),
                const Text(
                  'EMPLOYMENT, BANK & PERSONAL DETAILS',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          if (_employmentExpanded) ...[
            const SizedBox(height: 14),
            _buildDateField(
              label: 'Joining Date',
              value: _joiningDate,
              onSelected: (d) => _joiningDate = d,
            ),
            if (widget.isDriver) ...[
              const SizedBox(height: 14),
              _buildTextField(
                label: 'Experience (Years)',
                controller: _experienceCtrl,
                requiredField: true,
                keyboardType: TextInputType.number,
              ),
            ],
            const SizedBox(height: 14),
            _buildTextField(
              label: 'Employee Code',
              controller: _employeeCodeCtrl,
            ),
            const SizedBox(height: 14),
            _buildNullableDropdown(
              label: 'Staff Bank Name',
              value: _staffBankName,
              options: kStaffBankNames,
              hint: '-- Select Bank --',
              onChanged: (v) => setState(() => _staffBankName = v),
            ),
            const SizedBox(height: 14),
            _buildNullableDropdown(
              label: 'School Bank Name',
              value: _schoolBankName,
              options: kStaffBankNames,
              hint: '-- Select Bank --',
              onChanged: (v) => setState(() => _schoolBankName = v),
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'Bank Account Number',
              controller: _bankAccountCtrl,
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'IFSC Code',
              controller: _ifscCtrl,
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'PF Number',
              controller: _pfNumberCtrl,
            ),
            const SizedBox(height: 14),
            _buildNullableDropdown(
              label: 'Staff Category',
              value: _staffCategory,
              options: kStaffCategories,
              hint: '-- Select Staff Category --',
              onChanged: (v) => setState(() => _staffCategory = v),
            ),
            const SizedBox(height: 14),
            _buildLabel('Biometric Id'),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _biometricIdCtrl,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration(hint: 'Biometric Id'),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _generateBiometricId,
                  child: const Text('Generate'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'Aadhar Number',
              controller: _aadharCtrl,
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'PAN Number',
              controller: _panCtrl,
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'Father Name',
              controller: _fatherNameCtrl,
            ),
            const SizedBox(height: 14),
            _buildTextField(
              label: 'Husband Name',
              controller: _husbandNameCtrl,
            ),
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
                onPressed: _showUploadDocumentDialog,
                icon: const Icon(Icons.upload_file, size: 18),
                label: const Text('Upload Document'),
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
                subtitle: Text(doc.type.label),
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
    Widget? suffixIcon,
  }) {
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

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool requiredField = false,
    bool obscureText = false,
    String? hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, requiredField: requiredField),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          decoration: _inputDecoration(hint: hint),
          validator: validator ??
              (requiredField
                  ? (val) {
                      if (val == null || val.trim().isEmpty) {
                        return '$label is required';
                      }
                      return null;
                    }
                  : null),
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? value,
    required ValueChanged<DateTime> onSelected,
    bool requiredField = false,
    DateTime? lastDate,
  }) {
    final text = value != null ? _dateFormat.format(value) : '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, requiredField: requiredField),
        InkWell(
          onTap: () => _pickDate(
            current: value,
            lastDate: lastDate,
            onSelected: onSelected,
          ),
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

  Widget _buildStringDropdown({
    required String label,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
    bool requiredField = false,
  }) {
    final effective = options.contains(value) ? value : options.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label, requiredField: requiredField),
        DropdownButtonFormField<String>(
          value: effective,
          isExpanded: true,
          decoration: _inputDecoration(),
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildNullableDropdown({
    required String label,
    required String? value,
    required List<String> options,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    final effective = value != null && options.contains(value) ? value : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        DropdownButtonFormField<String?>(
          value: effective,
          isExpanded: true,
          decoration: _inputDecoration(),
          hint: Text(hint),
          items: [
            DropdownMenuItem<String?>(value: null, child: Text(hint)),
            ...options.map(
              (o) => DropdownMenuItem<String?>(value: o, child: Text(o)),
            ),
          ],
          onChanged: onChanged,
        ),
      ],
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
