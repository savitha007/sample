import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_state.dart';
import '../utils/responsive.dart';
import '../widgets/resource_card.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  String _query = '';
  bool _savedOnly = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 2);

    final filtered = widget.state.resources.where((item) {
      if (_savedOnly && !item.isSaved) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return item.title.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          item.summary.toLowerCase().contains(q);
    }).toList();

    return ListView(
      padding: padding,
      children: [
        Text(
          'Family Resources',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: AppConstants.spaceXs),
        Text(
          'Practical guides for speech, school support, and caregiver well-being.',
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        TextField(
          onChanged: (value) => setState(() => _query = value),
          decoration: const InputDecoration(
            hintText: 'Search guides...',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        Align(
          alignment: Alignment.centerLeft,
          child: FilterChip(
            label: const Text('Saved only'),
            selected: _savedOnly,
            onSelected: (value) => setState(() => _savedOnly = value),
          ),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceXl),
            child: Center(
              child: Text(
                'No matching guides found.',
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
              crossAxisCount: columns,
              crossAxisSpacing: AppConstants.spaceMd,
              mainAxisSpacing: AppConstants.spaceMd,
              mainAxisExtent: 210,
            ),
            itemBuilder: (context, index) {
              final item = filtered[index];
              return ResourceCard(
                item: item,
                onToggleSave: () => widget.state.toggleSavedResource(item.id),
              );
            },
          ),
      ],
    );
  }
}
