import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../utils/responsive.dart';

enum AppointmentStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  completed('Completed'),
  cancelled('Cancelled');

  const AppointmentStatus(this.label);
  final String label;

  bool get canCancel => this == pending || this == confirmed;
  bool get isUpcoming => this == pending || this == confirmed;
}

class _HistoryAppointment {
  const _HistoryAppointment({
    required this.reference,
    required this.service,
    required this.specialist,
    required this.dateLabel,
    required this.timeLabel,
    required this.location,
    required this.status,
  });

  final String reference;
  final String service;
  final String specialist;
  final String dateLabel;
  final String timeLabel;
  final String location;
  final AppointmentStatus status;

  _HistoryAppointment copyWith({AppointmentStatus? status}) =>
      _HistoryAppointment(
        reference: reference,
        service: service,
        specialist: specialist,
        dateLabel: dateLabel,
        timeLabel: timeLabel,
        location: location,
        status: status ?? this.status,
      );
}

class AppointmentHistoryScreen extends StatefulWidget {
  const AppointmentHistoryScreen({super.key});

  @override
  State<AppointmentHistoryScreen> createState() =>
      _AppointmentHistoryScreenState();
}

class _AppointmentHistoryScreenState extends State<AppointmentHistoryScreen> {
  String _filter = 'All';

  static const List<String> _filters = ['All', 'Upcoming', 'Previous'];

  // Sample demo appointments.
  late List<_HistoryAppointment> _appointments = [
    const _HistoryAppointment(
      reference: 'SP-2026-4102',
      service: 'Speech Therapy Session',
      specialist: 'Dr. Elena Morales',
      dateLabel: 'Thu, Jan 2, 2027',
      timeLabel: '10:00 AM',
      location: 'BrightSteps Therapy Centre',
      status: AppointmentStatus.confirmed,
    ),
    const _HistoryAppointment(
      reference: 'SP-2026-4298',
      service: 'Occupational Therapy Check-in',
      specialist: 'Jordan Lee, OTR/L',
      dateLabel: 'Mon, Jan 6, 2027',
      timeLabel: '2:15 PM',
      location: 'Sunrise Pediatric Rehab',
      status: AppointmentStatus.pending,
    ),
    const _HistoryAppointment(
      reference: 'SP-2026-3841',
      service: 'IEP & School Support Planning',
      specialist: 'Ms. Hannah Brooks',
      dateLabel: 'Fri, Dec 12, 2026',
      timeLabel: '11:00 AM',
      location: 'Horizon Inclusive Academy',
      status: AppointmentStatus.completed,
    ),
    const _HistoryAppointment(
      reference: 'SP-2026-3520',
      service: 'Parent Guidance Consultation',
      specialist: 'Helping Hands Network',
      dateLabel: 'Tue, Nov 24, 2026',
      timeLabel: '4:00 PM',
      location: 'Online · Video Call',
      status: AppointmentStatus.cancelled,
    ),
  ];

  Future<void> _confirmCancel(_HistoryAppointment item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel appointment?'),
        content: Text(
          'Do you want to cancel ${item.service} (${item.reference}) scheduled for ${item.dateLabel} at ${item.timeLabel}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Cancel Appointment'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() {
      _appointments = [
        for (final entry in _appointments)
          if (entry.reference == item.reference)
            entry.copyWith(status: AppointmentStatus.cancelled)
          else
            entry,
      ];
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Appointment ${item.reference} cancelled.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Color _statusBg(ColorScheme colors, AppointmentStatus status) {
    return switch (status) {
      AppointmentStatus.pending => colors.tertiaryContainer,
      AppointmentStatus.confirmed => colors.primaryContainer,
      AppointmentStatus.completed => colors.secondaryContainer,
      AppointmentStatus.cancelled => colors.errorContainer,
    };
  }

  Color _statusFg(ColorScheme colors, AppointmentStatus status) {
    return switch (status) {
      AppointmentStatus.pending => colors.onTertiaryContainer,
      AppointmentStatus.confirmed => colors.onPrimaryContainer,
      AppointmentStatus.completed => colors.onSecondaryContainer,
      AppointmentStatus.cancelled => colors.onErrorContainer,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);

    final filtered = _appointments.where((item) {
      return switch (_filter) {
        'Upcoming' => item.status.isUpcoming,
        'Previous' => !item.status.isUpcoming,
        _ => true,
      };
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Appointment History')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: padding,
            children: [
              Text(
                'Your appointments',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                'View upcoming and previous visits, check statuses, or cancel upcoming demo bookings.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Wrap(
                spacing: AppConstants.spaceSm,
                children: [
                  for (final label in _filters)
                    ChoiceChip(
                      label: Text(label),
                      selected: _filter == label,
                      onSelected: (_) => setState(() => _filter = label),
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceLg),
              if (filtered.isEmpty)
                Card(
                  color: colors.surface,
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spaceXl),
                    child: Center(
                      child: Text(
                        'No appointments in this view.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                )
              else
                for (final item in filtered)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: Card(
                      color: colors.surface,
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.spaceMd),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.reference,
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: colors.primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Chip(
                                  label: Text(item.status.label),
                                  visualDensity: VisualDensity.compact,
                                  side: BorderSide.none,
                                  backgroundColor: _statusBg(colors, item.status),
                                  labelStyle:
                                      theme.textTheme.labelSmall?.copyWith(
                                    color: _statusFg(colors, item.status),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.service,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${item.specialist} · ${item.location}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: AppConstants.spaceSm),
                            Row(
                              children: [
                                Icon(Icons.calendar_today_outlined,
                                    size: 16, color: colors.onSurfaceVariant),
                                const SizedBox(width: 6),
                                Text(
                                  '${item.dateLabel} at ${item.timeLabel}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            if (item.status.canCancel) ...[
                              const SizedBox(height: AppConstants.spaceSm),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: () => _confirmCancel(item),
                                  icon: Icon(Icons.cancel_outlined,
                                      size: 18, color: colors.error),
                                  label: Text(
                                    'Cancel',
                                    style: TextStyle(color: colors.error),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
