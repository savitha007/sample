import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
import '../providers/favorites_store.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key, required this.listing});

  final SupportListing listing;

  IconData _categoryIcon(String category) {
    return switch (category) {
      'Therapy Centres' => Icons.medical_services_outlined,
      'Special Schools' => Icons.school_outlined,
      'Support Groups' => Icons.groups_outlined,
      _ => Icons.favorite_outline_rounded,
    };
  }

  void _showActionFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);

    final hasPhone = listing.phone.trim().isNotEmpty;
    final hasEmail = listing.email != null && listing.email!.trim().isNotEmpty;
    final hasWebsite =
        listing.website != null && listing.website!.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(listing.name),
        actions: [
          ListenableBuilder(
            listenable: FavoritesStore.instance,
            builder: (context, _) {
              final saved = FavoritesStore.instance.isFavorite(listing.id);
              return IconButton(
                tooltip: saved ? 'Remove from saved places' : 'Save place',
                onPressed: () {
                  FavoritesStore.instance.toggle(listing);
                  _showActionFeedback(
                    context,
                    saved
                        ? 'Removed from Saved Places'
                        : 'Added to Saved Places',
                  );
                },
                icon: Icon(
                  saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: saved ? colors.error : null,
                ),
              );
            },
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: padding,
            children: [
              // Header banner with category, rating, and description
              Card(
                color: colors.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.spaceLg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: colors.surface,
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusSm),
                            ),
                            child: Icon(
                              _categoryIcon(listing.category),
                              color: colors.primary,
                            ),
                          ),
                          const Spacer(),
                          Chip(
                            avatar: const Icon(Icons.star_rounded, size: 16),
                            label: Text(listing.rating),
                            side: BorderSide.none,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.spaceMd),
                      Text(
                        listing.category,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceXs),
                      Text(
                        listing.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      Text(
                        listing.description,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: colors.onPrimaryContainer.withValues(alpha: 0.92),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),

              // Quick contact actions (shown only when details are available)
              if (hasPhone || hasEmail || hasWebsite) ...[
                Wrap(
                  spacing: AppConstants.spaceSm,
                  runSpacing: AppConstants.spaceSm,
                  children: [
                    if (hasPhone)
                      FilledButton.icon(
                        onPressed: () => _showActionFeedback(
                          context,
                          'Demo mode: Calling ${listing.phone}',
                        ),
                        icon: const Icon(Icons.call_rounded, size: 18),
                        label: const Text('Call'),
                      ),
                    if (hasEmail)
                      FilledButton.tonalIcon(
                        onPressed: () => _showActionFeedback(
                          context,
                          'Demo mode: Emailing ${listing.email}',
                        ),
                        icon: const Icon(Icons.email_outlined, size: 18),
                        label: const Text('Email'),
                      ),
                    if (hasWebsite)
                      OutlinedButton.icon(
                        onPressed: () => _showActionFeedback(
                          context,
                          'Demo mode: Opening ${listing.website}',
                        ),
                        icon: const Icon(Icons.language_rounded, size: 18),
                        label: const Text('Website'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusMd),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceLg),
              ],

              // Services
              if (listing.highlights.isNotEmpty) ...[
                const SectionHeader(title: 'Services & programs'),
                Wrap(
                  spacing: AppConstants.spaceSm,
                  runSpacing: AppConstants.spaceSm,
                  children: [
                    for (final item in listing.highlights)
                      Chip(
                        label: Text(item),
                        side: BorderSide.none,
                        backgroundColor: colors.secondaryContainer,
                        labelStyle: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onSecondaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceLg),
              ],

              // Facilities
              if (listing.facilities.isNotEmpty) ...[
                const SectionHeader(title: 'Facilities'),
                Wrap(
                  spacing: AppConstants.spaceSm,
                  runSpacing: AppConstants.spaceSm,
                  children: [
                    for (final facility in listing.facilities)
                      Chip(
                        avatar: const Icon(Icons.check_circle_outline_rounded, size: 16),
                        label: Text(facility),
                        side: BorderSide.none,
                        backgroundColor: colors.surfaceContainerHighest,
                      ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceLg),
              ],

              // Map & location section (gracefully handles online/unavailable locations)
              const SectionHeader(title: 'Map & location'),
              _MapLocationCard(
                address: listing.address,
                distance: listing.distance,
                onOpenDirections: (url) => _showActionFeedback(
                  context,
                  'Demo mode: Opening Google Maps ($url)',
                ),
              ),
              const SizedBox(height: AppConstants.spaceLg),

              // Location, timings & contact details
              const SectionHeader(title: 'Location & contact details'),
              InfoCard(
                icon: Icons.location_on_outlined,
                title: 'Address (${listing.distance})',
                subtitle: listing.address,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              InfoCard(
                icon: Icons.schedule_rounded,
                title: 'Available timings',
                subtitle: listing.hours,
              ),
              if (hasPhone) ...[
                const SizedBox(height: AppConstants.spaceSm),
                InfoCard(
                  icon: Icons.phone_outlined,
                  title: 'Phone number',
                  subtitle: listing.phone,
                ),
              ],
              if (hasEmail) ...[
                const SizedBox(height: AppConstants.spaceSm),
                InfoCard(
                  icon: Icons.email_outlined,
                  title: 'Email address',
                  subtitle: listing.email!,
                ),
              ],
              if (hasWebsite) ...[
                const SizedBox(height: AppConstants.spaceSm),
                InfoCard(
                  icon: Icons.language_rounded,
                  title: 'Website',
                  subtitle: listing.website!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MapLocationCard extends StatelessWidget {
  const _MapLocationCard({
    required this.address,
    required this.distance,
    required this.onOpenDirections,
  });

  final String address;
  final String distance;
  final ValueChanged<String> onOpenDirections;

  bool get _isRemote {
    final lower = address.trim().toLowerCase();
    return lower.contains('online') ||
        lower.contains('remote') ||
        lower.contains('video call');
  }

  bool get _hasPhysicalAddress => address.trim().isNotEmpty && !_isRemote;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (!_hasPhysicalAddress) {
      return Card(
        color: colors.surface,
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spaceMd),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                ),
                child: Icon(
                  _isRemote ? Icons.videocam_outlined : Icons.location_off_outlined,
                  color: colors.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isRemote
                          ? 'Online service — no physical location'
                          : 'Location information unavailable',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _isRemote
                          ? 'Directions are not needed. Join using the session details provided.'
                          : 'A verified street address has not been provided for this listing yet.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    final mapsUrl =
        'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address.trim())}';

    return Card(
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 140,
            color: colors.primaryContainer.withValues(alpha: 0.45),
            padding: const EdgeInsets.all(AppConstants.spaceMd),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_outlined, size: 36, color: colors.primary),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Location preview (no verified map coordinates)',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppConstants.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  distance,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.icon(
                    onPressed: () => onOpenDirections(mapsUrl),
                    icon: const Icon(Icons.directions_rounded, size: 18),
                    label: const Text('Open in Google Maps'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
