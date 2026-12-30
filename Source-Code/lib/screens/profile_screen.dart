import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_state.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profile = state.childProfile;
    final padding = Responsive.pagePadding(context);

    return ListView(
      padding: padding,
      children: [
        Card(
          color: colors.surface,
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spaceLg),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: colors.primaryContainer,
                  child: Text(
                    profile.name.characters.first,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Age ${profile.age} · ${profile.careFocus}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        const SectionHeader(title: 'Care details'),
        InfoCard(
          icon: Icons.chat_bubble_outline_rounded,
          title: 'Communication style',
          subtitle: profile.communicationStyle,
        ),
        const SizedBox(height: AppConstants.spaceSm),
        InfoCard(
          icon: Icons.sticky_note_2_outlined,
          title: 'Helpful notes',
          subtitle: profile.notes,
        ),
        const SizedBox(height: AppConstants.spaceSm),
        InfoCard(
          icon: Icons.phone_in_talk_outlined,
          title: 'Emergency contact (${profile.caregiverName})',
          subtitle: profile.emergencyContact,
        ),
        const SizedBox(height: AppConstants.spaceLg),
        const SectionHeader(title: 'Appearance'),
        Card(
          color: colors.surface,
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spaceMd),
            child: SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text('System'),
                  icon: Icon(Icons.brightness_auto_rounded),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text('Light'),
                  icon: Icon(Icons.light_mode_rounded),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text('Dark'),
                  icon: Icon(Icons.dark_mode_rounded),
                ),
              ],
              selected: {state.themeMode},
              onSelectionChanged: (selection) => state.setThemeMode(selection.first),
            ),
          ),
        ),
      ],
    );
  }
}
