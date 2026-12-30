import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/resource_item.dart';

class ResourceCard extends StatelessWidget {
  const ResourceCard({
    super.key,
    required this.item,
    required this.onToggleSave,
  });

  final ResourceItem item;
  final VoidCallback onToggleSave;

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
                Chip(
                  label: Text(item.category),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                  backgroundColor: colors.primaryContainer,
                  labelStyle: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: item.isSaved ? 'Remove bookmark' : 'Save guide',
                  onPressed: onToggleSave,
                  icon: Icon(
                    item.isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: item.isSaved ? colors.primary : colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Text(
              item.title,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppConstants.spaceXs),
            Text(
              item.summary,
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: AppConstants.spaceMd),
            Text(
              item.readTime,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
