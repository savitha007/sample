import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_state.dart';
import '../routes/app_destinations.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/routine_tile.dart';
import '../widgets/section_header.dart';
import '../widgets/stat_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 3, desktop: 3);
    final nextAppointment = state.appointments.firstOrNull;
    final upcomingRoutines = state.routines.where((item) => !item.isCompleted).take(3).toList();

    return ListView(
      padding: padding,
      children: [
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spaceLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${state.childProfile.caregiverName.split(' ').first}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  'Caring for ${state.childProfile.name} · ${state.childProfile.careFocus}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppConstants.spaceSm,
          crossAxisSpacing: AppConstants.spaceSm,
          childAspectRatio: columns == 1 ? 3.8 : 2.3,
          children: [
            StatCard(
              label: 'Routines completed',
              value: '${state.completedRoutinesCount}/${state.routines.length}',
              icon: Icons.check_circle_outline_rounded,
              onTap: () => state.selectTab(AppDestinations.routinesIndex),
            ),
            StatCard(
              label: 'Saved guides',
              value: '${state.savedResourcesCount}',
              icon: Icons.bookmark_outline_rounded,
              onTap: () => state.selectTab(AppDestinations.resourcesIndex),
            ),
            StatCard(
              label: 'Upcoming visits',
              value: '${state.appointments.length}',
              icon: Icons.calendar_today_outlined,
              onTap: () => state.selectTab(AppDestinations.appointmentsIndex),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceLg),
        if (nextAppointment != null) ...[
          SectionHeader(
            title: 'Next appointment',
            actionLabel: 'View all',
            onAction: () => state.selectTab(AppDestinations.appointmentsIndex),
          ),
          InfoCard(
            icon: Icons.event_available_rounded,
            title: nextAppointment.title,
            subtitle:
                '${nextAppointment.dateLabel} at ${nextAppointment.timeLabel}\n${nextAppointment.specialist} · ${nextAppointment.location}',
            onTap: () => state.selectTab(AppDestinations.appointmentsIndex),
          ),
          const SizedBox(height: AppConstants.spaceLg),
        ],
        SectionHeader(
          title: 'Today’s next steps',
          actionLabel: 'See routines',
          onAction: () => state.selectTab(AppDestinations.routinesIndex),
        ),
        if (upcomingRoutines.isEmpty)
          const InfoCard(
            icon: Icons.celebration_rounded,
            title: 'All routines complete!',
            subtitle: 'Great job supporting your child today.',
          )
        else
          for (final routine in upcomingRoutines)
            Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
              child: RoutineTile(
                item: routine,
                onToggle: () => state.toggleRoutine(routine.id),
              ),
            ),
      ],
    );
  }
}
