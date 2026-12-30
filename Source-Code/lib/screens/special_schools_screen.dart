import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../utils/responsive.dart';
import 'listing_detail_screen.dart';

class _SpecialSchool {
  const _SpecialSchool({
    required this.listing,
    required this.ageGroup,
    required this.educationalSupport,
    required this.facilities,
  });

  final SupportListing listing;
  final String ageGroup;
  final String educationalSupport;
  final List<String> facilities;
}

class SpecialSchoolsScreen extends StatefulWidget {
  const SpecialSchoolsScreen({super.key});

  @override
  State<SpecialSchoolsScreen> createState() => _SpecialSchoolsScreenState();
}

class _SpecialSchoolsScreenState extends State<SpecialSchoolsScreen> {
  String _selectedAgeGroup = 'All';
  String _query = '';

  static const List<String> _ageFilters = [
    'All',
    'Ages 3–6',
    'Ages 4–14',
    'Ages 6–18',
  ];

  // Sample demo data for display purposes only.
  static const List<_SpecialSchool> _sampleSchools = [
    _SpecialSchool(
      ageGroup: 'Ages 4–14',
      educationalSupport: 'Individualized Education Plans (IEP) & speech-integrated classrooms',
      facilities: ['Sensory Room', 'Wheelchair Access', 'On-site Nurse'],
      listing: SupportListing(
        id: 'ss1',
        name: 'Horizon Inclusive Academy',
        category: 'Special Schools',
        description:
            'Small-class inclusive school offering individualized education plans and on-site therapists.',
        address: '450 Cedar Park Road',
        distance: '2.5 km away',
        hours: 'Mon–Fri · 8:00 AM – 3:00 PM',
        phone: '+1 (555) 488-7701',
        rating: '4.7',
        highlights: ['IEP Support', 'Sensory Room', 'Wheelchair Access', 'On-site Nurse'],
      ),
    ),
    _SpecialSchool(
      ageGroup: 'Ages 3–6',
      educationalSupport: 'Early-childhood visual learning & communication-focused play',
      facilities: ['Quiet Zone', 'Visual Learning Lab', 'Safe Playground'],
      listing: SupportListing(
        id: 'ss2',
        name: 'Meadowbrook Early Learning',
        category: 'Special Schools',
        description:
            'Adaptive early-childhood learning programs focused on communication and foundational life skills.',
        address: '122 Riverbend Lane',
        distance: '3.4 km away',
        hours: 'Mon–Fri · 8:30 AM – 2:30 PM',
        phone: '+1 (555) 612-8839',
        rating: '4.5',
        highlights: ['Early Intervention', 'Quiet Zone', 'Visual Learning Lab'],
      ),
    ),
    _SpecialSchool(
      ageGroup: 'Ages 6–18',
      educationalSupport: 'Life skills coaching, adaptive academics & vocational readiness',
      facilities: ['Assistive Tech Lab', 'OT Studio', 'Transport Available'],
      listing: SupportListing(
        id: 'ss3',
        name: 'Oakwood Bridge School',
        category: 'Special Schools',
        description:
            'Supportive K–12 environment blending adaptive academics with independence and career skills.',
        address: '780 Pinehurst Boulevard',
        distance: '4.1 km away',
        hours: 'Mon–Fri · 8:00 AM – 3:30 PM',
        phone: '+1 (555) 745-2298',
        rating: '4.8',
        highlights: ['Assistive Tech Lab', 'Life Skills', 'Transport Available'],
      ),
    ),
  ];

  void _openDetails(_SpecialSchool school) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ListingDetailScreen(listing: school.listing),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 2);
    final q = _query.trim().toLowerCase();

    final filtered = _sampleSchools.where((school) {
      final matchesAge =
          _selectedAgeGroup == 'All' || school.ageGroup == _selectedAgeGroup;
      if (!matchesAge) return false;
      if (q.isEmpty) return true;
      return school.listing.name.toLowerCase().contains(q) ||
          school.listing.address.toLowerCase().contains(q) ||
          school.educationalSupport.toLowerCase().contains(q) ||
          school.facilities.any((f) => f.toLowerCase().contains(q));
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Special Schools')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: padding,
            children: [
              // Clear sample data notice
              Container(
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: colors.onSecondaryContainer,
                      size: 20,
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        'Sample Data: School listings, facilities, and contact details shown below are demo information for preview purposes.',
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
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Search school name, facility, or support...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Wrap(
                spacing: AppConstants.spaceSm,
                runSpacing: AppConstants.spaceXs,
                children: [
                  for (final filter in _ageFilters)
                    FilterChip(
                      label: Text(filter),
                      selected: _selectedAgeGroup == filter,
                      onSelected: (_) => setState(() => _selectedAgeGroup = filter),
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceLg),
              if (filtered.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceXl),
                  child: Center(
                    child: Text(
                      'No sample schools match your filter.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filtered.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: AppConstants.spaceMd,
                    mainAxisSpacing: AppConstants.spaceMd,
                    mainAxisExtent: 300,
                  ),
                  itemBuilder: (context, index) {
                    final school = filtered[index];
                    return _SchoolCard(
                      school: school,
                      onViewDetails: () => _openDetails(school),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SchoolCard extends StatelessWidget {
  const _SchoolCard({
    required this.school,
    required this.onViewDetails,
  });

  final _SpecialSchool school;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final listing = school.listing;

    return Card(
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
                    listing.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spaceSm),
                Chip(
                  label: Text(school.ageGroup),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                  backgroundColor: colors.tertiaryContainer,
                  labelStyle: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onTertiaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceXs),
            Text(
              school.educationalSupport,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final facility in school.facilities)
                  Chip(
                    label: Text(facility),
                    visualDensity: VisualDensity.compact,
                    side: BorderSide.none,
                    backgroundColor: colors.primaryContainer,
                    labelStyle: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16, color: colors.onSurfaceVariant),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${listing.address} · ${listing.distance}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.phone_outlined, size: 16, color: colors.onSurfaceVariant),
                const SizedBox(width: 6),
                Text(
                  listing.phone,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: onViewDetails,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
