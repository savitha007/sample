import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../utils/responsive.dart';
import 'listing_detail_screen.dart';

class _SupportGroup {
  const _SupportGroup({
    required this.listing,
    required this.format,
  });

  final SupportListing listing;
  final String format;
}

class SupportGroupsScreen extends StatefulWidget {
  const SupportGroupsScreen({super.key});

  @override
  State<SupportGroupsScreen> createState() => _SupportGroupsScreenState();
}

class _SupportGroupsScreenState extends State<SupportGroupsScreen> {
  String _selectedFormat = 'All';
  bool _savedOnly = false;
  String _query = '';
  final Set<String> _savedIds = {'sg1'};

  static const List<String> _formats = ['All', 'In-Person', 'Online'];

  // Sample demo data for display purposes only.
  static const List<_SupportGroup> _sampleGroups = [
    _SupportGroup(
      format: 'In-Person',
      listing: SupportListing(
        id: 'sg1',
        name: 'Helping Hands Parent Circle',
        category: 'Support Groups',
        description:
            'Warm weekly meetups for parents and caregivers to share tips, wins, and encouragement.',
        address: 'Community Library · Room B',
        distance: '0.9 km away',
        hours: 'Every Wednesday · 6:00 PM – 7:30 PM',
        phone: '+1 (555) 703-9940',
        rating: '4.9',
        highlights: ['In-Person', 'Weekly Meetups', 'Free to Join'],
      ),
    ),
    _SupportGroup(
      format: 'Online',
      listing: SupportListing(
        id: 'sg2',
        name: 'Caregivers Together Online',
        category: 'Support Groups',
        description:
            'Peer-led virtual support sessions covering school advocacy, respite, and self-care.',
        address: 'Online · Video Call',
        distance: 'Remote',
        hours: 'Every Saturday · 10:00 AM – 11:15 AM',
        phone: '+1 (555) 812-3302',
        rating: '4.8',
        highlights: ['Online', 'IEP Tips', 'Self-Care'],
      ),
    ),
    _SupportGroup(
      format: 'In-Person',
      listing: SupportListing(
        id: 'sg3',
        name: 'Coffee & Connection Morning',
        category: 'Support Groups',
        description:
            'Relaxed monthly gathering for families navigating early childhood therapy and school transitions.',
        address: 'Oakridge Family Hub · Hall A',
        distance: '2.3 km away',
        hours: '1st Friday monthly · 9:30 AM – 11:00 AM',
        phone: '+1 (555) 640-5512',
        rating: '4.7',
        highlights: ['In-Person', 'Early Childhood', 'Caregiver Network'],
      ),
    ),
    _SupportGroup(
      format: 'Online',
      listing: SupportListing(
        id: 'sg4',
        name: 'Evening Respite & Q&A Group',
        category: 'Support Groups',
        description:
            'Short evening check-ins with practical routine ideas and peer support for busy caregivers.',
        address: 'Online · Audio & Video',
        distance: 'Remote',
        hours: 'Every Tuesday · 8:00 PM – 8:45 PM',
        phone: '+1 (555) 902-1187',
        rating: '4.6',
        highlights: ['Online', 'Evening Check-in', 'Routine Tips'],
      ),
    ),
  ];

  void _toggleSaved(String id) {
    setState(() {
      if (_savedIds.contains(id)) {
        _savedIds.remove(id);
      } else {
        _savedIds.add(id);
      }
    });
  }

  void _openDetails(_SupportGroup group) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ListingDetailScreen(listing: group.listing),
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

    final filtered = _sampleGroups.where((group) {
      if (_savedOnly && !_savedIds.contains(group.listing.id)) return false;
      if (_selectedFormat != 'All' && group.format != _selectedFormat) return false;
      if (q.isEmpty) return true;
      return group.listing.name.toLowerCase().contains(q) ||
          group.listing.description.toLowerCase().contains(q) ||
          group.listing.address.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Support Groups')),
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
                    Icon(
                      Icons.info_outline_rounded,
                      color: colors.onSecondaryContainer,
                      size: 20,
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        'Sample Data: Support groups, schedules, and contact details shown below are demo information.',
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
                  hintText: 'Search support groups or locations...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: AppConstants.spaceSm),
              Wrap(
                spacing: AppConstants.spaceSm,
                runSpacing: AppConstants.spaceXs,
                children: [
                  for (final format in _formats)
                    FilterChip(
                      label: Text(format),
                      selected: _selectedFormat == format,
                      onSelected: (_) => setState(() => _selectedFormat = format),
                    ),
                  FilterChip(
                    avatar: Icon(
                      _savedOnly ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      size: 18,
                    ),
                    label: Text('Saved (${_savedIds.length})'),
                    selected: _savedOnly,
                    onSelected: (value) => setState(() => _savedOnly = value),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceLg),
              if (filtered.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceXl),
                  child: Center(
                    child: Text(
                      'No support groups match your filter.',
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
                    mainAxisExtent: 280,
                  ),
                  itemBuilder: (context, index) {
                    final group = filtered[index];
                    final isSaved = _savedIds.contains(group.listing.id);
                    return _SupportGroupCard(
                      group: group,
                      isSaved: isSaved,
                      onToggleSave: () => _toggleSaved(group.listing.id),
                      onViewDetails: () => _openDetails(group),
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

class _SupportGroupCard extends StatelessWidget {
  const _SupportGroupCard({
    required this.group,
    required this.isSaved,
    required this.onToggleSave,
    required this.onViewDetails,
  });

  final _SupportGroup group;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final listing = group.listing;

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
                IconButton(
                  tooltip: isSaved ? 'Remove saved group' : 'Save group',
                  onPressed: onToggleSave,
                  icon: Icon(
                    isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: isSaved ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            Text(
              listing.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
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
                Icon(Icons.schedule_rounded,
                    size: 16, color: colors.onSurfaceVariant),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    listing.hours,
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
