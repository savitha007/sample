import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/support_listing.dart';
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);

    return Scaffold(
      appBar: AppBar(title: Text(listing.name)),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: padding,
            children: [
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
                              borderRadius: BorderRadius.circular(AppConstants.radiusSm),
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
              const SizedBox(height: AppConstants.spaceLg),
              const SectionHeader(title: 'Location & contact'),
              InfoCard(
                icon: Icons.location_on_outlined,
                title: listing.distance,
                subtitle: listing.address,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              InfoCard(
                icon: Icons.schedule_rounded,
                title: 'Opening hours',
                subtitle: listing.hours,
              ),
              const SizedBox(height: AppConstants.spaceSm),
              InfoCard(
                icon: Icons.phone_outlined,
                title: 'Phone',
                subtitle: listing.phone,
              ),
              const SizedBox(height: AppConstants.spaceLg),
              const SectionHeader(title: 'Available support'),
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
            ],
          ),
        ),
      ),
    );
  }
}
