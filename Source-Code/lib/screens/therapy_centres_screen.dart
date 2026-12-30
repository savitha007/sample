import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../utils/responsive.dart';
import 'listing_detail_screen.dart';

class TherapyCentresScreen extends StatefulWidget {
  const TherapyCentresScreen({super.key});

  @override
  State<TherapyCentresScreen> createState() => _TherapyCentresScreenState();
}

class _TherapyCentresScreenState extends State<TherapyCentresScreen> {
  String _selectedTherapy = 'All';
  String _query = '';

  static const List<String> _filters = [
    'All',
    'Speech Therapy',
    'Occupational Therapy',
    'Behavioral Support',
    'Sensory Integration',
  ];

  // Sample demo data for display purposes only.
  static const List<SupportListing> _sampleCentres = [
    SupportListing(
      id: 'tc1',
      name: 'BrightSteps Therapy Centre',
      category: 'Therapy Centres',
      description:
          'Child-friendly clinic offering speech, occupational, and sensory integration therapy for ages 2–12.',
      address: '214 Maple Street, Suite 204',
      distance: '1.2 km away',
      hours: 'Mon–Sat · 8:30 AM – 6:00 PM',
      phone: '+1 (555) 201-4430',
      rating: '4.8',
      highlights: ['Speech Therapy', 'Occupational Therapy', 'Sensory Integration'],
    ),
    SupportListing(
      id: 'tc2',
      name: 'CalmPath Behavioral Clinic',
      category: 'Therapy Centres',
      description:
          'Family-centered behavioral coaching, play therapy, and home routine guidance.',
      address: '88 Oakridge Avenue',
      distance: '2.1 km away',
      hours: 'Mon–Fri · 9:00 AM – 5:30 PM',
      phone: '+1 (555) 390-1124',
      rating: '4.6',
      highlights: ['Behavioral Support', 'Speech Therapy', 'Parent Coaching'],
    ),
    SupportListing(
      id: 'tc3',
      name: 'Sunrise Pediatric Rehab',
      category: 'Therapy Centres',
      description:
          'Multidisciplinary pediatric centre with quiet sensory rooms and individualized therapy plans.',
      address: '305 Harbor View Drive',
      distance: '3.0 km away',
      hours: 'Mon–Fri · 8:00 AM – 5:00 PM',
      phone: '+1 (555) 418-6620',
      rating: '4.9',
      highlights: ['Occupational Therapy', 'Sensory Integration', 'Physical Support'],
    ),
    SupportListing(
      id: 'tc4',
      name: 'Kindred Voices Speech Studio',
      category: 'Therapy Centres',
      description:
          'Focused on early communication, visual cards, AAC support, and social play groups.',
      address: '57 Elmwood Court',
      distance: '1.8 km away',
      hours: 'Tue–Sat · 9:30 AM – 6:00 PM',
      phone: '+1 (555) 519-7841',
      rating: '4.7',
      highlights: ['Speech Therapy', 'Behavioral Support', 'AAC Support'],
    ),
  ];

  void _openDetails(SupportListing centre) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ListingDetailScreen(listing: centre),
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

    final filtered = _sampleCentres.where((centre) {
      final matchesTherapy = _selectedTherapy == 'All' ||
          centre.highlights.contains(_selectedTherapy);
      if (!matchesTherapy) return false;
      if (q.isEmpty) return true;
      return centre.name.toLowerCase().contains(q) ||
          centre.address.toLowerCase().contains(q) ||
          centre.highlights.any((t) => t.toLowerCase().contains(q));
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Therapy Centres')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: padding,
            children: [
              // Clear sample/demo data notice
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
                        'Sample Information: The centres, ratings, distances, and contact details shown below are demo data for preview purposes.',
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
                  hintText: 'Search centre name, therapy, or location...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Wrap(
                spacing: AppConstants.spaceSm,
                runSpacing: AppConstants.spaceXs,
                children: [
                  for (final filter in _filters)
                    FilterChip(
                      label: Text(filter),
                      selected: _selectedTherapy == filter,
                      onSelected: (_) => setState(() => _selectedTherapy = filter),
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceLg),
              if (filtered.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceXl),
                  child: Center(
                    child: Text(
                      'No sample therapy centres match your filter.',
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
                    mainAxisExtent: 268,
                  ),
                  itemBuilder: (context, index) {
                    final centre = filtered[index];
                    return _TherapyCentreCard(
                      centre: centre,
                      onViewDetails: () => _openDetails(centre),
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

class _TherapyCentreCard extends StatelessWidget {
  const _TherapyCentreCard({
    required this.centre,
    required this.onViewDetails,
  });

  final SupportListing centre;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
                    centre.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spaceSm),
                Chip(
                  avatar: Icon(Icons.star_rounded, size: 16, color: colors.tertiary),
                  label: Text(centre.rating),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceXs),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final therapy in centre.highlights)
                  Chip(
                    label: Text(therapy),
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
                    '${centre.address} · ${centre.distance}',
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
                  centre.phone,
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
