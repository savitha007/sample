import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../services/data_repository.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';

class _AdminFeedback {
  const _AdminFeedback({
    required this.id,
    required this.author,
    required this.message,
    this.resolved = false,
  });

  final String id;
  final String author;
  final String message;
  final bool resolved;

  _AdminFeedback copyWith({bool? resolved}) => _AdminFeedback(
        id: id,
        author: author,
        message: message,
        resolved: resolved ?? this.resolved,
      );
}

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key, this.repository});

  final DataRepository? repository;

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  late final DataRepository _repo =
      widget.repository ?? LocalDemoDataRepository();

  String _activeSection = 'Listings';
  List<SupportListing> _listings = [];

  List<_AdminFeedback> _feedback = const [
    _AdminFeedback(
      id: 'fb1',
      author: 'Priya P.',
      message: 'Would love more evening hours listed for speech therapy centres.',
    ),
    _AdminFeedback(
      id: 'fb2',
      author: 'Samira K.',
      message: 'The IEP preparation guide was very helpful for our school meeting.',
      resolved: true,
    ),
  ];

  final List<({String ref, String title, String date, String status})>
      _appointments = [
    (
      ref: 'SP-2026-4102',
      title: 'Speech Therapy · BrightSteps',
      date: 'Thu, Jan 2 · 10:00 AM',
      status: 'Confirmed',
    ),
    (
      ref: 'SP-2026-4298',
      title: 'OT Check-in · Sunrise Rehab',
      date: 'Mon, Jan 6 · 2:15 PM',
      status: 'Pending',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _refreshListings();
  }

  Future<void> _refreshListings() async {
    final data = await _repo.fetchListings();
    if (!mounted) return;
    setState(() => _listings = data);
  }

  Future<void> _openListingForm([SupportListing? existing]) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final addrCtrl = TextEditingController(text: existing?.address ?? '');
    final phoneCtrl = TextEditingController(text: existing?.phone ?? '');
    final hoursCtrl = TextEditingController(
      text: existing?.hours ?? 'Mon–Fri · 9:00 AM – 5:00 PM',
    );
    String category = existing?.category ?? 'Therapy Centres';
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existing == null ? 'Create Listing' : 'Edit Listing'),
        content: SizedBox(
          width: 440,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    value: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: const [
                      DropdownMenuItem(
                        value: 'Therapy Centres',
                        child: Text('Therapy Centres'),
                      ),
                      DropdownMenuItem(
                        value: 'Special Schools',
                        child: Text('Special Schools'),
                      ),
                      DropdownMenuItem(
                        value: 'Support Groups',
                        child: Text('Support Groups'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) category = value;
                    },
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Description'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  TextFormField(
                    controller: addrCtrl,
                    decoration: const InputDecoration(labelText: 'Address'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  TextFormField(
                    controller: phoneCtrl,
                    decoration: const InputDecoration(labelText: 'Phone'),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  TextFormField(
                    controller: hoursCtrl,
                    decoration:
                        const InputDecoration(labelText: 'Available timings'),
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.of(context).pop(true);
              }
            },
            child: Text(existing == null ? 'Create' : 'Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      final listing = SupportListing(
        id: existing?.id ?? 'adm_${DateTime.now().millisecondsSinceEpoch}',
        name: nameCtrl.text.trim(),
        category: category,
        description: descCtrl.text.trim(),
        address: addrCtrl.text.trim(),
        distance: existing?.distance ?? 'Demo location',
        hours: hoursCtrl.text.trim(),
        phone: phoneCtrl.text.trim(),
        rating: existing?.rating ?? 'New',
        highlights: existing?.highlights ?? const ['Demo Listing'],
      );
      await _repo.saveListing(listing);
      await _refreshListings();
    }

    nameCtrl.dispose();
    descCtrl.dispose();
    addrCtrl.dispose();
    phoneCtrl.dispose();
    hoursCtrl.dispose();
  }

  Future<void> _deleteListing(String id) async {
    await _repo.deleteListing(id);
    await _refreshListings();
  }

  void _toggleFeedback(String id) {
    setState(() {
      _feedback = [
        for (final item in _feedback)
          if (item.id == id)
            item.copyWith(resolved: !item.resolved)
          else
            item,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 3, desktop: 3);

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      floatingActionButton: _activeSection == 'Listings'
          ? FloatingActionButton.extended(
              onPressed: () => _openListingForm(),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Listing'),
            )
          : null,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: padding,
            children: [
              Container(
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(Icons.cloud_off_outlined,
                        color: colors.onSecondaryContainer, size: 20),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        '${_repo.backendLabel} — All changes stay local until Firebase is configured.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSecondaryContainer,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppConstants.spaceSm,
                crossAxisSpacing: AppConstants.spaceSm,
                childAspectRatio: columns == 1 ? 3.8 : 2.3,
                children: [
                  StatCard(
                    label: 'Managed listings',
                    value: '${_listings.length}',
                    icon: Icons.storefront_outlined,
                  ),
                  StatCard(
                    label: 'User feedback',
                    value: '${_feedback.length}',
                    icon: Icons.feedback_outlined,
                  ),
                  StatCard(
                    label: 'Appointments',
                    value: '${_appointments.length}',
                    icon: Icons.calendar_today_outlined,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Wrap(
                spacing: AppConstants.spaceSm,
                children: [
                  for (final section in const [
                    'Listings',
                    'Feedback',
                    'Appointments',
                  ])
                    ChoiceChip(
                      label: Text(section),
                      selected: _activeSection == section,
                      onSelected: (_) =>
                          setState(() => _activeSection = section),
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceLg),
              if (_activeSection == 'Listings') ...[
                SectionHeader(title: 'Manage listings (${_listings.length})'),
                for (final item in _listings)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: InfoCard(
                      icon: Icons.location_city_outlined,
                      title: '${item.name} · ${item.category}',
                      subtitle: '${item.description}\n${item.address}',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Edit listing',
                            onPressed: () => _openListingForm(item),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: 'Delete listing',
                            onPressed: () => _deleteListing(item.id),
                            icon: Icon(Icons.delete_outline_rounded,
                                color: colors.error),
                          ),
                        ],
                      ),
                    ),
                  ),
              ] else if (_activeSection == 'Feedback') ...[
                const SectionHeader(title: 'User feedback'),
                for (final item in _feedback)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: InfoCard(
                      icon: item.resolved
                          ? Icons.check_circle_outline_rounded
                          : Icons.chat_bubble_outline_rounded,
                      title:
                          '${item.author} · ${item.resolved ? 'Resolved' : 'Open'}',
                      subtitle: item.message,
                      trailing: TextButton(
                        onPressed: () => _toggleFeedback(item.id),
                        child: Text(item.resolved ? 'Reopen' : 'Resolve'),
                      ),
                    ),
                  ),
              ] else ...[
                const SectionHeader(title: 'Appointment overview'),
                for (final appt in _appointments)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: InfoCard(
                      icon: Icons.confirmation_number_outlined,
                      title: '${appt.ref} · ${appt.title}',
                      subtitle: appt.date,
                      trailing: Chip(
                        label: Text(appt.status),
                        visualDensity: VisualDensity.compact,
                        side: BorderSide.none,
                      ),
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
