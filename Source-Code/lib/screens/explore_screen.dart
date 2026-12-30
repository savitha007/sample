import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../utils/responsive.dart';
import '../widgets/section_header.dart';
import 'listing_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedCategory = 'All';
  String _query = '';

  static const List<SupportListing> _listings = [
    SupportListing(
      id: 'l1',
      name: 'BrightSteps Therapy Centre',
      category: 'Therapy Centres',
      description:
          'Speech, occupational, and sensory integration therapy tailored for children ages 2–12.',
      address: '214 Maple Street, Suite 204',
      distance: '1.2 km away',
      hours: 'Mon–Sat · 8:30 AM – 6:00 PM',
      phone: '+1 (555) 201-4430',
      rating: '4.8',
      highlights: ['Speech Therapy', 'Occupational Therapy', 'Sensory Room'],
    ),
    SupportListing(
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
    SupportListing(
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
      highlights: ['IEP Support', 'Small Classes', 'Ages 4–14'],
    ),
    SupportListing(
      id: 'l4',
      name: 'Meadowbrook Learning Hub',
      category: 'Special Schools',
      description:
          'Adaptive early-childhood learning programs focused on communication and life skills.',
      address: '122 Riverbend Lane',
      distance: '3.4 km away',
      hours: 'Mon–Fri · 8:30 AM – 3:30 PM',
      phone: '+1 (555) 612-8839',
      rating: '4.5',
      highlights: ['Life Skills', 'Visual Learning', 'Ages 3–10'],
    ),
    SupportListing(
      id: 'l5',
      name: 'Helping Hands Parent Circle',
      category: 'Support Groups',
      description:
          'Warm weekly meetups for parents and caregivers to share tips, wins, and encouragement.',
      address: 'Community Library · Room B',
      distance: '0.9 km away',
      hours: 'Every Wednesday · 6:00 PM – 7:30 PM',
      phone: '+1 (555) 703-9940',
      rating: '4.9',
      highlights: ['Weekly Meetups', 'Free to Join', 'Caregiver Network'],
    ),
    SupportListing(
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
  ];

  static const _categories = [
    ('All', Icons.grid_view_rounded),
    ('Therapy Centres', Icons.medical_services_outlined),
    ('Special Schools', Icons.school_outlined),
    ('Support Groups', Icons.groups_outlined),
  ];

  int _countFor(String category) {
    if (category == 'All') return _listings.length;
    return _listings.where((item) => item.category == category).length;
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
    final categoryCols = Responsive.gridColumns(context, mobile: 2, tablet: 4, desktop: 4);
    final listCols = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 3);
    final q = _query.trim().toLowerCase();

    final filtered = _listings.where((item) {
      if (_selectedCategory != 'All' && item.category != _selectedCategory) {
        return false;
      }
      if (q.isEmpty) return true;
      return item.name.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q) ||
          item.address.toLowerCase().contains(q);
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
          'Browse therapy centres, special schools, and family support groups in one place.',
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        TextField(
          onChanged: (value) => setState(() => _query = value),
          decoration: const InputDecoration(
            hintText: 'Search by name, service, or location...',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        const SectionHeader(title: 'Categories'),
        GridView.count(
          crossAxisCount: categoryCols,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppConstants.spaceSm,
          crossAxisSpacing: AppConstants.spaceSm,
          childAspectRatio: categoryCols == 2 ? 2.1 : 1.9,
          children: [
            for (final (label, icon) in _categories)
              _CategoryCard(
                label: label,
                icon: icon,
                count: _countFor(label),
                selected: _selectedCategory == label,
                onTap: () => setState(() => _selectedCategory = label),
              ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceLg),
        SectionHeader(
          title: _selectedCategory == 'All'
              ? 'All support services (${filtered.length})'
              : '$_selectedCategory (${filtered.length})',
        ),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceXl),
            child: Center(
              child: Text(
                'No support services match your search.',
                style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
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
              final item = filtered[index];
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

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.label,
    required this.icon,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: selected ? colors.primaryContainer : colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: selected ? colors.onPrimaryContainer : colors.primary,
                size: 22,
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: selected ? colors.onPrimaryContainer : colors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '$count listings',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: selected
                      ? colors.onPrimaryContainer.withValues(alpha: 0.8)
                      : colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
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
                  Icon(Icons.location_on_outlined, size: 16, color: colors.onSurfaceVariant),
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
