import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_state.dart';
import '../utils/responsive.dart';
import '../widgets/routine_tile.dart';

class RoutinesScreen extends StatefulWidget {
  const RoutinesScreen({super.key, required this.state});

  final AppState state;

  @override
  State<RoutinesScreen> createState() => _RoutinesScreenState();
}

class _RoutinesScreenState extends State<RoutinesScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final categories = ['All', 'Morning', 'Therapy', 'Sensory', 'Evening'];

    final filtered = widget.state.routines.where((item) {
      return _selectedCategory == 'All' || item.category == _selectedCategory;
    }).toList();

    return ListView(
      padding: padding,
      children: [
        Text(
          'Daily Routines',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: AppConstants.spaceXs),
        Text(
          'Track calm, predictable steps for your child’s day.',
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        Card(
          color: colors.surface,
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.state.completedRoutinesCount} of ${widget.state.routines.length} completed',
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: AppConstants.spaceSm),
                LinearProgressIndicator(
                  value: widget.state.routineProgress,
                  borderRadius: BorderRadius.circular(8),
                  minHeight: 8,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        Wrap(
          spacing: AppConstants.spaceSm,
          runSpacing: AppConstants.spaceXs,
          children: [
            for (final category in categories)
              FilterChip(
                label: Text(category),
                selected: _selectedCategory == category,
                onSelected: (_) => setState(() => _selectedCategory = category),
              ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceMd),
        for (final item in filtered)
          Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
            child: RoutineTile(
              item: item,
              onToggle: () => widget.state.toggleRoutine(item.id),
            ),
          ),
      ],
    );
  }
}
