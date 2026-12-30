import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../utils/responsive.dart';
import '../widgets/section_header.dart';
import 'listing_detail_screen.dart';

class _SearchableListing {
  const _SearchableListing({
    required this.listing,
    required this.area,
    required this.needs,
    required this.serviceTypes,
  });

  final SupportListing listing;
  final String area;
  final Set<String> needs;
  final Set<String> serviceTypes;
}

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final Set<String> _selectedCategories = {};
  final Set<String> _selectedLocations = {};
  final Set<String> _selectedNeeds = {};
  final Set<String> _selectedServiceTypes = {};

  bool _showFilters = true;

  static const List<String> _categories = [
    'Therapy Centres',
    'Special Schools',
    'Support Groups',
  ];

  static const List<String> _locations = [
    'Downtown',
    'Oakridge',
    'Cedar Park',
    'Online',
  ];

  static const List<String> _needsOptions = [
    'Speech & Communication',
    'Sensory Support',
    'Autism Support',
    'Mobility & Access',
    'Learning Support',
  ];

  static const List<String> _serviceTypeOptions = [
    'In-Person',
    'Online',
    'Individual',
    'Group',
  ];

  static const List<_SearchableListing> _items = [
    _SearchableListing(
      area: 'Downtown',
      needs: {'Speech & Communication', 'Sensory Support', 'Autism Support'},
      serviceTypes: {'In-Person', 'Individual'},
      listing: SupportListing(
        id: 'l1',
        name: 'BrightSteps Therapy Centre',
        category: 'Therapy Centres',
        description:
            'Speech, occupational, and sensory integration therapy tailored for children ages 2–12.',
        address: '214 Maple Street, Downtown',
        distance: '1.2 km away',
        hours: 'Mon–Sat · 8:30 AM – 6:00 PM',
        phone: '+1 (555) 201-4430',
        rating: '4.8',
        highlights: ['Speech Therapy', 'Occupational Therapy', 'Sensory Room'],
      ),
    ),
    _SearchableListing(
      area: 'Oakridge',
      needs: {'Autism Support', 'Speech & Communication'},
      serviceTypes: {'In-Person', 'Individual', 'Online'},
      listing: SupportListing(
        id: 'l2',
        name: 'CalmPath Behavioral Clinic',
        category: 'Therapy Centres',
        description:
            'Family-centered behavioral coaching, play therapy, and home routine guidance.',
        address: '88 Oakridge Avenue',
        distance: '2.1 km away',
        hours: 'Mon–Fri · 9:00 AM – 5:30 PM',
        phone: '+1 (555) 390-1124',
        rating: '4.6',
        highlights: ['Play Therapy', 'Parent Coaching', 'Assessment'],
      ),
    ),
    _SearchableListing(
      area: 'Cedar Park',
      needs: {'Learning Support', 'Sensory Support', 'Mobility & Access'},
      serviceTypes: {'In-Person', 'Group'},
      listing: SupportListing(
        id: 'l3',
        name: 'Horizon Inclusive Academy',
        category: 'Special Schools',
        description:
            'Small-class inclusive school offering individualized education plans and on-site therapists.',
        address: '450 Cedar Park Road',
        distance: '2.5 km away',
        hours: 'Mon–Fri · 8:00 AM – 3:00 PM',
        phone: '+1 (555) 488-7701',
        rating: '4.7',
        highlights: ['IEP Support', 'Small Classes', 'Wheelchair Access'],
      ),
    ),
    _SearchableListing(
      area: 'Downtown',
      needs: {'Speech & Communication', 'Learning Support'},
      serviceTypes: {'In-Person', 'Group'},
      listing: SupportListing(
        id: 'l4',
        name: 'Meadowbrook Learning Hub',
        category: 'Special Schools',
        description:
            'Adaptive early-childhood learning programs focused on communication and life skills.',
        address: '122 Riverbend Lane, Downtown',
        distance: '3.4 km away',
        hours: 'Mon–Fri · 8:30 AM – 3:30 PM',
        phone: '+1 (555) 612-8839',
        rating: '4.5',
        highlights: ['Life Skills', 'Visual Learning', 'Ages 3–10'],
      ),
    ),
    _SearchableListing(
      area: 'Oakridge',
      needs: {'Autism Support', 'Sensory Support', 'Learning Support'},
      serviceTypes: {'In-Person', 'Group'},
      listing: SupportListing(
        id: 'l5',
        name: 'Helping Hands Parent Circle',
        category: 'Support Groups',
        description:
            'Warm weekly meetups for parents and caregivers to share tips, wins, and encouragement.',
        address: 'Oakridge Community Library · Room B',
        distance: '0.9 km away',
        hours: 'Every Wednesday · 6:00 PM – 7:30 PM',
        phone: '+1 (555) 703-9940',
        rating: '4.9',
        highlights: ['Weekly Meetups', 'Free to Join', 'Caregiver Network'],
      ),
    ),
    _SearchableListing(
      area: 'Online',
      needs: {'Speech & Communication', 'Learning Support', 'Mobility & Access'},
      serviceTypes: {'Online', 'Group'},
      listing: SupportListing(
        id: 'l6',
        name: 'Caregivers Together Online',
        category: 'Support Groups',
        description:
            'Peer-led virtual support sessions covering school advocacy, respite, and self-care.',
        address: 'Online · Video Call',
        distance: 'Remote',
        hours: 'Every Saturday · 10:00 AM – 11:15 AM',
        phone: '+1 (555) 812-3302',
        rating: '4.8',
        highlights: ['Online Sessions', 'IEP Tips', 'Self-Care'],
      ),
    ),
  ];

  int get _activeFilterCount =>
      _selectedCategories.length +
      _selectedLocations.length +
      _selectedNeeds.length +
      _selectedServiceTypes.length;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggle(Set<String> target, String value) {
    setState(() {
      if (target.contains(value)) {
        target.remove(value);
      } else {
        target.add(value);
      }
    });
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedCategories.clear();
      _selectedLocations.clear();
      _selectedNeeds.clear();
      _selectedServiceTypes.clear();
    });
  }

  void _openListing(SupportListing listing) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ListingDetailScreen(listing: listing),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final listCols = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 3);
    final q = _query.trim().toLowerCase();

    final filtered = _items.where((item) {
      if (_selectedCategories.isNotEmpty &&
          !_selectedCategories.contains(item.listing.category)) {
        return false;
      }
      if (_selectedLocations.isNotEmpty && !_selectedLocations.contains(item.area)) {
        return false;
      }
      if (_selectedNeeds.isNotEmpty &&
          !_selectedNeeds.any(item.needs.contains)) {
        return false;
      }
      if (_selectedServiceTypes.isNotEmpty &&
          !_selectedServiceTypes.any(item.serviceTypes.contains)) {
        return false;
      }
      if (q.isEmpty) return true;
      return item.listing.name.toLowerCase().contains(q) ||
          item.listing.category.toLowerCase().contains(q) ||
          item.listing.description.toLowerCase().contains(q) ||
          item.listing.address.toLowerCase().contains(q) ||
          item.needs.any((n) => n.toLowerCase().contains(q)) ||
          item.serviceTypes.any((s) => s.toLowerCase().contains(q));
    }).toList();

    return ListView(
      padding: padding,
      children: [
        Text(
          'Explore Services',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: AppConstants.spaceXs),
        Text(
          'Search and filter therapy centres, special schools, and support groups.',
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search by name, need, location, or service...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close_rounded),
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(width: AppConstants.spaceSm),
            FilledButton.tonalIcon(
              onPressed: () => setState(() => _showFilters = !_showFilters),
              icon: const Icon(Icons.tune_rounded, size: 18),
              label: Text(
                _activeFilterCount > 0 ? 'Filters ($_activeFilterCount)' : 'Filters',
              ),
            ),
          ],
        ),
        if (_showFilters) ...[
          const SizedBox(height: AppConstants.spaceMd),
          Card(
            color: colors.surface,
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Filter services (multiple selections supported)',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      if (_activeFilterCount > 0 || _query.isNotEmpty)
                        TextButton.icon(
                          onPressed: _clearFilters,
                          icon: const Icon(Icons.clear_all_rounded, size: 18),
                          label: const Text('Clear filters'),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  _FilterGroup(
                    label: 'Category',
                    options: _categories,
                    selected: _selectedCategories,
                    onToggle: (v) => _toggle(_selectedCategories, v),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  _FilterGroup(
                    label: 'Location',
                    options: _locations,
                    selected: _selectedLocations,
                    onToggle: (v) => _toggle(_selectedLocations, v),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  _FilterGroup(
                    label: 'Disability-related needs',
                    options: _needsOptions,
                    selected: _selectedNeeds,
                    onToggle: (v) => _toggle(_selectedNeeds, v),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  _FilterGroup(
                    label: 'Service type',
                    options: _serviceTypeOptions,
                    selected: _selectedServiceTypes,
                    onToggle: (v) => _toggle(_selectedServiceTypes, v),
                  ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: AppConstants.spaceLg),
        SectionHeader(
          title: 'Results (${filtered.length})',
          actionLabel: _activeFilterCount > 0 ? 'Clear all' : null,
          onAction: _activeFilterCount > 0 ? _clearFilters : null,
        ),
        if (filtered.isEmpty)
          Card(
            color: colors.surface,
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spaceXl),
              child: Column(
                children: [
                  Icon(Icons.search_off_rounded,
                      size: 40, color: colors.onSurfaceVariant),
                  const SizedBox(height: AppConstants.spaceSm),
                  Text(
                    'No services match your current filters.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  TextButton(
                    onPressed: _clearFilters,
                    child: const Text('Clear filters'),
                  ),
                ],
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: listCols,
              crossAxisSpacing: AppConstants.spaceMd,
              mainAxisSpacing: AppConstants.spaceMd,
              mainAxisExtent: 230,
            ),
            itemBuilder: (context, index) {
              final item = filtered[index].listing;
              return _ListingCard(
                listing: item,
                onTap: () => _openListing(item),
              );
            },
          ),
      ],
    );
  }
}

class _FilterGroup extends StatelessWidget {
  const _FilterGroup({
    required this.label,
    required this.options,
    required this.selected,
    required this.onToggle,
  });

  final String label;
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
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final option in options)
              FilterChip(
                label: Text(option),
                selected: selected.contains(option),
                onSelected: (_) => onToggle(option),
                visualDensity: VisualDensity.compact,
              ),
          ],
        ),
      ],
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({required this.listing, required this.onTap});

  final SupportListing listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      listing.category,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(Icons.star_rounded, size: 16, color: colors.tertiary),
                  const SizedBox(width: 2),
                  Text(
                    listing.rating,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                listing.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Expanded(
                child: Text(
                  listing.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      size: 16, color: colors.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      '${listing.address} · ${listing.distance}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, size: 20, color: colors.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
