import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/favorites_store.dart';
import '../utils/responsive.dart';
import 'listing_detail_screen.dart';

class SavedPlacesScreen extends StatefulWidget {
  const SavedPlacesScreen({super.key});

  @override
  State<SavedPlacesScreen> createState() => _SavedPlacesScreenState();
}

class _SavedPlacesScreenState extends State<SavedPlacesScreen> {
  final FavoritesStore _store = FavoritesStore.instance;
  String _selectedCategory = 'All';

  static const List<String> _categories = [
    'All',
    'Therapy Centres',
    'Special Schools',
    'Support Groups',
  ];

  @override
  void initState() {
    super.initState();
    _store.load();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 3);

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Places')),
      body: ListenableBuilder(
        listenable: _store,
        builder: (context, _) {
          final filtered = _store.items.where((item) {
            return _selectedCategory == 'All' || item.category == _selectedCategory;
          }).toList();

          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
              child: ListView(
                padding: padding,
                children: [
                  Text(
                    'Your favourite places (${_store.count})',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceXs),
                  Text(
                    'Saved therapy centres, special schools, and support groups synced locally across the app.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceMd),
                  Wrap(
                    spacing: AppConstants.spaceSm,
                    runSpacing: AppConstants.spaceXs,
                    children: [
                      for (final category in _categories)
                        FilterChip(
                          label: Text(category),
                          selected: _selectedCategory == category,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = category),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  if (filtered.isEmpty)
                    Card(
                      color: colors.surface,
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.spaceXl),
                        child: Column(
                          children: [
                            Icon(
                              Icons.favorite_border_rounded,
                              size: 40,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(height: AppConstants.spaceSm),
                            Text(
                              _store.count == 0
                                  ? 'No saved places yet.'
                                  : 'No saved places in $_selectedCategory.',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Tap the heart icon on any listing to save it here.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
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
                        crossAxisCount: columns,
                        crossAxisSpacing: AppConstants.spaceMd,
                        mainAxisSpacing: AppConstants.spaceMd,
                        mainAxisExtent: 190,
                      ),
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Card(
                          color: colors.surface,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    ListingDetailScreen(listing: item),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(AppConstants.spaceMd),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.category,
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: colors.primary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Remove from saved places',
                                        onPressed: () => _store.remove(item.id),
                                        icon: Icon(
                                          Icons.favorite_rounded,
                                          color: colors.error,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    item.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Expanded(
                                    child: Text(
                                      item.description,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        size: 16,
                                        color: colors.onSurfaceVariant,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          item.address,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
