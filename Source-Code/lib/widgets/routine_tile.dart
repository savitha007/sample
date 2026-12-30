import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/routine_item.dart';

class RoutineTile extends StatelessWidget {
  const RoutineTile({
    super.key,
    required this.item,
    required this.onToggle,
  });

  final RoutineItem item;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: CheckboxListTile(
        value: item.isCompleted,
        onChanged: (_) => onToggle(),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spaceMd,
          vertical: AppConstants.spaceXs,
        ),
        title: Text(
          item.title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            decoration: item.isCompleted ? TextDecoration.lineThrough : null,
            color: item.isCompleted ? colors.onSurfaceVariant : colors.onSurface,
          ),
        ),
        subtitle: Text('${item.timeLabel} · ${item.category}'),
      ),
    );
  }
}
