import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class ChildSupportProfileScreen extends StatefulWidget {
  const ChildSupportProfileScreen({super.key});

  @override
  State<ChildSupportProfileScreen> createState() =>
      _ChildSupportProfileScreenState();
}

class _ChildSupportProfileScreenState extends State<ChildSupportProfileScreen> {
  static const String _storageKey = 'specialpro_child_support_profile';

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  String _ageGroup = '4–6 years';
  final Set<String> _supportNeeds = {'Speech & Communication'};
  final Set<String> _interests = {'Music & Rhythm'};
  final Set<String> _preferredServices = {'Therapy Centres'};
  bool _isSaving = false;

  static const List<String> _ageGroups = [
    '0–3 years',
    '4–6 years',
    '7–12 years',
    '13–18 years',
  ];

  static const List<String> _needOptions = [
    'Speech & Communication',
    'Sensory Support',
    'Autism Support',
    'Learning Support',
    'Mobility & Access',
  ];

  static const List<String> _interestOptions = [
    'Music & Rhythm',
    'Art & Drawing',
    'Outdoor Play',
    'Reading & Stories',
    'Building & Puzzles',
    'Swimming',
  ];

  static const List<String> _serviceOptions = [
    'Therapy Centres',
    'Special Schools',
    'Support Groups',
    'Online Sessions',
  ];

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;

    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      if (!mounted) return;
      setState(() {
        _nameController.text = (data['name'] as String?) ?? '';
        _ageGroup = (data['ageGroup'] as String?) ?? '4–6 years';
        _supportNeeds
          ..clear()
          ..addAll(List<String>.from(data['supportNeeds'] ?? const []));
        _interests
          ..clear()
          ..addAll(List<String>.from(data['interests'] ?? const []));
        _preferredServices
          ..clear()
          ..addAll(List<String>.from(data['preferredServices'] ?? const []));
      });
    } catch (_) {
      // Ignore malformed local data and keep defaults.
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final prefs = await SharedPreferences.getInstance();
    final payload = jsonEncode({
      'name': _nameController.text.trim(),
      'ageGroup': _ageGroup,
      'supportNeeds': _supportNeeds.toList(),
      'interests': _interests.toList(),
      'preferredServices': _preferredServices.toList(),
    });
    await prefs.setString(_storageKey, payload);

    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Child support profile saved locally.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _toggle(Set<String> set, String value) {
    setState(() {
      if (set.contains(value)) {
        set.remove(value);
      } else {
        set.add(value);
      }
    });
  }

  List<({String title, String subtitle, IconData icon})> _recommendations() {
    final results = <({String title, String subtitle, IconData icon})>[];
    final childLabel = _nameController.text.trim().isEmpty
        ? 'your child'
        : _nameController.text.trim();

    if (_supportNeeds.contains('Speech & Communication')) {
      results.add((
        title: 'Speech & Communication Therapy',
        subtitle: 'Tailored for $childLabel ($_ageGroup) using visual cards & play.',
        icon: Icons.record_voice_over_outlined,
      ));
    }
    if (_supportNeeds.contains('Sensory Support') ||
        _supportNeeds.contains('Autism Support')) {
      results.add((
        title: 'Sensory-Friendly Centres',
        subtitle: 'Quiet spaces and gentle routines suited for $childLabel.',
        icon: Icons.spa_outlined,
      ));
    }
    if (_preferredServices.contains('Special Schools') ||
        _supportNeeds.contains('Learning Support')) {
      results.add((
        title: 'Inclusive Special Schools',
        subtitle: 'Small classes and IEP planning for $_ageGroup.',
        icon: Icons.school_outlined,
      ));
    }
    if (_preferredServices.contains('Support Groups')) {
      results.add((
        title: 'Parent & Caregiver Support Groups',
        subtitle: 'Connect with local families sharing similar needs.',
        icon: Icons.groups_outlined,
      ));
    }
    if (results.isEmpty) {
      results.add((
        title: 'Explore All Support Services',
        subtitle: 'Select support needs or preferred services above to personalize recommendations.',
        icon: Icons.explore_outlined,
      ));
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final recs = _recommendations();

    return Scaffold(
      appBar: AppBar(title: const Text('Child Support Profile')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: padding,
              children: [
                Text(
                  'Personalize care recommendations',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Saved locally on your device so you can update it anytime.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                Card(
                  color: colors.surface,
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spaceMd),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          controller: _nameController,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Child’s name or nickname',
                            hintText: 'e.g., Maya',
                            prefixIcon: Icon(Icons.child_care_rounded),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter a name or nickname.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        Text(
                          'Age group',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppConstants.spaceSm),
                        Wrap(
                          spacing: AppConstants.spaceSm,
                          runSpacing: AppConstants.spaceXs,
                          children: [
                            for (final group in _ageGroups)
                              ChoiceChip(
                                label: Text(group),
                                selected: _ageGroup == group,
                                onSelected: (_) =>
                                    setState(() => _ageGroup = group),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        _ChipSection(
                          title: 'Support needs',
                          options: _needOptions,
                          selected: _supportNeeds,
                          onToggle: (v) => _toggle(_supportNeeds, v),
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        _ChipSection(
                          title: 'Interests',
                          options: _interestOptions,
                          selected: _interests,
                          onToggle: (v) => _toggle(_interests, v),
                        ),
                        const SizedBox(height: AppConstants.spaceMd),
                        _ChipSection(
                          title: 'Preferred services',
                          options: _serviceOptions,
                          selected: _preferredServices,
                          onToggle: (v) => _toggle(_preferredServices, v),
                        ),
                        const SizedBox(height: AppConstants.spaceLg),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.icon(
                            onPressed: _isSaving ? null : _saveProfile,
                            icon: const Icon(Icons.save_outlined, size: 18),
                            label: Text(_isSaving ? 'Saving...' : 'Save Profile'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceLg),
                const SectionHeader(title: 'Personalized recommendations'),
                for (final rec in recs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: InfoCard(
                      icon: rec.icon,
                      title: rec.title,
                      subtitle: rec.subtitle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChipSection extends StatelessWidget {
  const _ChipSection({
    required this.title,
    required this.options,
    required this.selected,
    required this.onToggle,
  });

  final String title;
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        Wrap(
          spacing: AppConstants.spaceSm,
          runSpacing: AppConstants.spaceXs,
          children: [
            for (final option in options)
              FilterChip(
                label: Text(option),
                selected: selected.contains(option),
                onSelected: (_) => onToggle(option),
              ),
          ],
        ),
      ],
    );
  }
}
