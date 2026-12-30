import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_state.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 2);

    return ListView(
      padding: padding,
      children: [
        Text(
          'Schedule',
          style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: AppConstants.spaceXs),
        Text(
          'Upcoming therapy sessions and school meetings.',
          style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.appointments.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppConstants.spaceMd,
            mainAxisSpacing: AppConstants.spaceMd,
            mainAxisExtent: 120,
          ),
          itemBuilder: (context, index) {
            final item = state.appointments[index];
            return InfoCard(
              icon: Icons.medical_services_outlined,
              title: item.title,
              subtitle:
                  '${item.dateLabel} · ${item.timeLabel}\n${item.specialist} · ${item.location}',
            );
          },
        ),
      ],
    );
  }
}
