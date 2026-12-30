import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../providers/app_state.dart';
import '../routes/app_destinations.dart';
import '../utils/responsive.dart';
import '../widgets/info_card.dart';
import '../widgets/section_header.dart';

class _SupportCentre {
  const _SupportCentre({
    required this.name,
    required this.type,
    required this.distance,
    required this.rating,
    required this.icon,
  });

  final String name;
  final String type;
  final String distance;
  final String rating;
  final IconData icon;
}

class _RecommendedService {
  const _RecommendedService({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.roles,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Set<UserRole> roles;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.state});

  final AppState state;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';

  static const List<_SupportCentre> _centres = [
    _SupportCentre(
      name: 'BrightSteps Therapy Centre',
      type: 'Speech & Occupational Therapy',
      distance: '1.2 km away',
      rating: '4.8',
      icon: Icons.medical_services_outlined,
    ),
    _SupportCentre(
      name: 'Horizon Inclusive Academy',
      type: 'Special School · Ages 4–14',
      distance: '2.5 km away',
      rating: '4.7',
      icon: Icons.school_outlined,
    ),
    _SupportCentre(
      name: 'Helping Hands Parent Circle',
      type: 'Weekly Support Group',
      distance: '0.9 km away',
      rating: '4.9',
      icon: Icons.groups_outlined,
    ),
  ];

  static const List<_RecommendedService> _services = [
    _RecommendedService(
      title: 'Speech & Communication Therapy',
      subtitle: 'Guided sessions using visual cards and play-based practice.',
      icon: Icons.record_voice_over_outlined,
      roles: {UserRole.parent, UserRole.caregiver},
    ),
    _RecommendedService(
      title: 'IEP & School Readiness Planning',
      subtitle: 'Prepare questions, goals, and classroom accommodation notes.',
      icon: Icons.assignment_outlined,
      roles: {UserRole.parent, UserRole.therapist},
    ),
    _RecommendedService(
      title: 'Sensory-Friendly Daily Routines',
      subtitle: 'Low-stress transition schedules designed for home caregivers.',
      icon: Icons.spa_outlined,
      roles: {UserRole.parent, UserRole.caregiver},
    ),
    _RecommendedService(
      title: 'Collaborative Progress Notes',
      subtitle: 'Share therapy milestones and home exercises with families.',
      icon: Icons.fact_check_outlined,
      roles: {UserRole.therapist},
    ),
    _RecommendedService(
      title: 'Respite & Caregiver Self-Care',
      subtitle: 'Short breaks, local relief support, and encouragement groups.',
      icon: Icons.volunteer_activism_outlined,
      roles: {UserRole.caregiver},
    ),
  ];

  String _welcomeSubtitle(UserRole role) {
    final childName = widget.state.childProfile.name;
    return switch (role) {
      UserRole.parent => 'Supporting $childName · ${widget.state.childProfile.careFocus}',
      UserRole.caregiver => 'Your daily care checklist and calm routine tools are ready.',
      UserRole.therapist => 'Track sessions, progress notes, and family collaboration.',
    };
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final role = state.selectedRole;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 3, desktop: 3);
    final query = _searchQuery.trim().toLowerCase();

    final filteredCentres = _centres.where((centre) {
      if (query.isEmpty) return true;
      return centre.name.toLowerCase().contains(query) ||
          centre.type.toLowerCase().contains(query);
    }).toList();

    final recommendedServices = _services.where((service) {
      final matchesRole = service.roles.contains(role);
      if (!matchesRole) return false;
      if (query.isEmpty) return true;
      return service.title.toLowerCase().contains(query) ||
          service.subtitle.toLowerCase().contains(query);
    }).toList();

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
                  _welcomeSubtitle(role),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimaryContainer.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: AppConstants.spaceMd),
                Wrap(
                  spacing: AppConstants.spaceSm,
                  runSpacing: AppConstants.spaceXs,
                  children: [
                    for (final item in UserRole.values)
                      ChoiceChip(
                        label: Text(item.label),
                        selected: role == item,
                        onSelected: (_) => state.setUserRole(item),
                        showCheckmark: false,
                        selectedColor: colors.primary,
                        labelStyle: theme.textTheme.labelMedium?.copyWith(
                          color: role == item
                              ? colors.onPrimary
                              : colors.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spaceMd),
        TextField(
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: const InputDecoration(
            hintText: 'Search therapy centres, schools, or services...',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        const SectionHeader(title: 'Quick actions'),
        Wrap(
          spacing: AppConstants.spaceSm,
          runSpacing: AppConstants.spaceSm,
          children: [
            ActionChip(
              avatar: const Icon(Icons.checklist_rounded, size: 18),
              label: const Text('Today’s Routines'),
              onPressed: () => state.selectTab(AppDestinations.routinesIndex),
            ),
            ActionChip(
              avatar: const Icon(Icons.calendar_today_rounded, size: 18),
              label: Text(role == UserRole.therapist ? 'View Sessions' : 'Schedule Visit'),
              onPressed: () => state.selectTab(AppDestinations.appointmentsIndex),
            ),
            ActionChip(
              avatar: const Icon(Icons.menu_book_rounded, size: 18),
              label: const Text('Saved Guides'),
              onPressed: () => state.selectTab(AppDestinations.resourcesIndex),
            ),
            ActionChip(
              avatar: const Icon(Icons.person_outline_rounded, size: 18),
              label: const Text('Care Profile'),
              onPressed: () => state.selectTab(AppDestinations.profileIndex),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceLg),
        const SectionHeader(title: 'Explore categories'),
        GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: AppConstants.spaceSm,
          crossAxisSpacing: AppConstants.spaceSm,
          childAspectRatio: columns == 1 ? 3.5 : 2.1,
          children: [
            InfoCard(
              icon: Icons.medical_services_outlined,
              title: 'Therapy Centres',
              subtitle: 'Speech, OT & behavioral support',
              onTap: () => state.selectTab(AppDestinations.appointmentsIndex),
            ),
            InfoCard(
              icon: Icons.school_outlined,
              title: 'Special Schools',
              subtitle: 'Inclusive learning & IEP support',
              onTap: () => state.selectTab(AppDestinations.resourcesIndex),
            ),
            InfoCard(
              icon: Icons.groups_outlined,
              title: 'Support Groups',
              subtitle: 'Connect with local families',
              onTap: () => state.selectTab(AppDestinations.resourcesIndex),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceLg),
        SectionHeader(
          title: 'Nearby support centres',
          actionLabel: 'Schedule',
          onAction: () => state.selectTab(AppDestinations.appointmentsIndex),
        ),
        if (filteredCentres.isEmpty)
          const InfoCard(
            icon: Icons.search_off_rounded,
            title: 'No matching centres',
            subtitle: 'Try searching with a different keyword.',
          )
        else
          for (final centre in filteredCentres)
            Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
              child: InfoCard(
                icon: centre.icon,
                title: centre.name,
                subtitle: '${centre.type} · ${centre.distance}',
                trailing: Chip(
                  avatar: const Icon(Icons.star_rounded, size: 16),
                  label: Text(centre.rating),
                  visualDensity: VisualDensity.compact,
                  side: BorderSide.none,
                ),
              ),
            ),
        const SizedBox(height: AppConstants.spaceLg),
        SectionHeader(
          title: 'Recommended for ${role.label}s',
          actionLabel: 'All guides',
          onAction: () => state.selectTab(AppDestinations.resourcesIndex),
        ),
        if (recommendedServices.isEmpty)
          const InfoCard(
            icon: Icons.search_off_rounded,
            title: 'No matching services',
            subtitle: 'Try clearing your search or switching roles.',
          )
        else
          for (final service in recommendedServices)
            Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
              child: InfoCard(
                icon: service.icon,
                title: service.title,
                subtitle: service.subtitle,
                onTap: () => state.selectTab(AppDestinations.resourcesIndex),
              ),
            ),
      ],
    );
  }
}
