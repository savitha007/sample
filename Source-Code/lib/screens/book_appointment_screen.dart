import 'dart:convert';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class _DemoBooking {
  const _DemoBooking({
    required this.reference,
    required this.service,
    required this.dateLabel,
    required this.timeSlot,
    required this.parentName,
    required this.phone,
    required this.notes,
  });

  final String reference;
  final String service;
  final String dateLabel;
  final String timeSlot;
  final String parentName;
  final String phone;
  final String notes;

  Map<String, dynamic> toMap() => {
        'reference': reference,
        'service': service,
        'dateLabel': dateLabel,
        'timeSlot': timeSlot,
        'parentName': parentName,
        'phone': phone,
        'notes': notes,
      };

  factory _DemoBooking.fromMap(Map<String, dynamic> map) => _DemoBooking(
        reference: map['reference'] as String,
        service: map['service'] as String,
        dateLabel: map['dateLabel'] as String,
        timeSlot: map['timeSlot'] as String,
        parentName: map['parentName'] as String,
        phone: map['phone'] as String,
        notes: (map['notes'] as String?) ?? '',
      );
}

class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  static const String _storageKey = 'specialpro_demo_bookings';

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  static const List<String> _services = [
    'Speech Therapy Session · BrightSteps Centre',
    'Occupational Therapy · Sunrise Rehab',
    'Behavioral Consultation · CalmPath Clinic',
    'School Support Planning · Horizon Academy',
    'Parent Guidance Call · Helping Hands',
  ];

  static const List<String> _timeSlots = [
    '9:00 AM',
    '10:30 AM',
    '12:00 PM',
    '2:30 PM',
    '4:00 PM',
  ];

  String _selectedService = _services.first;
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 2));
  String _selectedTime = _timeSlots.first;
  List<_DemoBooking> _bookings = [];

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  String _generateReference() {
    final code = 1000 + Random().nextInt(9000);
    return 'SP-${DateTime.now().year}-$code';
  }

  Future<void> _loadBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      if (!mounted) return;
      setState(() {
        _bookings = decoded
            .map((e) => _DemoBooking.fromMap(e as Map<String, dynamic>))
            .toList();
      });
    } catch (_) {
      // Ignore malformed demo bookings.
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 120)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _submitBooking() async {
    if (!_formKey.currentState!.validate()) return;

    final booking = _DemoBooking(
      reference: _generateReference(),
      service: _selectedService,
      dateLabel: _formatDate(_selectedDate),
      timeSlot: _selectedTime,
      parentName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      notes: _notesController.text.trim(),
    );

    final updated = [booking, ..._bookings];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(updated.map((b) => b.toMap()).toList()),
    );

    if (!mounted) return;
    setState(() {
      _bookings = updated;
      _notesController.clear();
    });

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          Icons.check_circle_rounded,
          color: Theme.of(context).colorScheme.primary,
          size: 40,
        ),
        title: const Text('Booking Confirmed'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reference: ${booking.reference}',
                style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text('Service: ${booking.service}'),
            Text('Date: ${booking.dateLabel} at ${booking.timeSlot}'),
            const SizedBox(height: 8),
            const Text(
              'Demo booking saved locally on your device.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: padding,
            children: [
              Text(
                'Schedule a support visit',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                'Demo bookings are stored locally and include a unique reference number.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceLg),
              Card(
                color: colors.surface,
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spaceMd),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DropdownButtonFormField<String>(
                          value: _selectedService,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Select service',
                            prefixIcon: Icon(Icons.medical_services_outlined),
                          ),
                          items: [
                            for (final service in _services)
                              DropdownMenuItem(
                                value: service,
                                child: Text(
                                  service,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selectedService = value);
                            }
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        InkWell(
                          onTap: _pickDate,
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMd),
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Preferred date',
                              prefixIcon: Icon(Icons.calendar_today_outlined),
                            ),
                            child: Text(_formatDate(_selectedDate)),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        Text(
                          'Preferred time',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppConstants.spaceSm),
                        Wrap(
                          spacing: AppConstants.spaceSm,
                          runSpacing: AppConstants.spaceXs,
                          children: [
                            for (final slot in _timeSlots)
                              ChoiceChip(
                                label: Text(slot),
                                selected: _selectedTime == slot,
                                onSelected: (_) =>
                                    setState(() => _selectedTime = slot),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        TextFormField(
                          controller: _nameController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Parent / caregiver name',
                            prefixIcon: Icon(Icons.person_outline_rounded),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().length < 2) {
                              return 'Please enter your name.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Contact phone number',
                            prefixIcon: Icon(Icons.phone_outlined),
                          ),
                          validator: (value) {
                            final digits =
                                (value ?? '').replaceAll(RegExp(r'\D'), '');
                            if (digits.length < 7) {
                              return 'Please enter a valid phone number.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            labelText: 'Notes (optional)',
                            hintText: 'Share any helpful preferences or questions...',
                            prefixIcon: Icon(Icons.sticky_note_2_outlined),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spaceLg),
                        FilledButton.icon(
                          onPressed: _submitBooking,
                          icon: const Icon(Icons.event_available_rounded, size: 18),
                          label: const Text('Confirm Booking'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_bookings.isNotEmpty) ...[
                const SizedBox(height: AppConstants.spaceLg),
                SectionHeader(title: 'Saved demo bookings (${_bookings.length})'),
                for (final booking in _bookings)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: InfoCard(
                      icon: Icons.confirmation_number_outlined,
                      title: '${booking.reference} · ${booking.service}',
                      subtitle:
                          '${booking.dateLabel} at ${booking.timeSlot}\n${booking.parentName} · ${booking.phone}',
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
