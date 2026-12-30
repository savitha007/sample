import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../utils/responsive.dart';

class _ParentGuideTopic {
  const _ParentGuideTopic({
    required this.title,
    required this.summary,
    required this.readTime,
    required this.icon,
    required this.tips,
  });

  final String title;
  final String summary;
  final String readTime;
  final IconData icon;
  final List<String> tips;
}

class ParentGuidesScreen extends StatefulWidget {
  const ParentGuidesScreen({super.key});

  @override
  State<ParentGuidesScreen> createState() => _ParentGuidesScreenState();
}

class _ParentGuidesScreenState extends State<ParentGuidesScreen> {
  String _selectedTopic = 'All';

  static const List<_ParentGuideTopic> _topics = [
    _ParentGuideTopic(
      title: 'Daily Care',
      summary: 'Calm, predictable routines that make mornings, meals, and bedtime smoother.',
      readTime: '4 min read',
      icon: Icons.wb_sunny_outlined,
      tips: [
        'Use a simple visual schedule so your child can see what comes next.',
        'Give a gentle 5-minute countdown before transitions or leaving home.',
        'Break bigger tasks (getting dressed, brushing teeth) into small, encouraging steps.',
      ],
    ),
    _ParentGuideTopic(
      title: 'Communication',
      summary: 'Practical ways to encourage expression using words, visuals, and play.',
      readTime: '5 min read',
      icon: Icons.record_voice_over_outlined,
      tips: [
        'Pause and give extra time to respond — processing often takes a few seconds longer.',
        'Pair short spoken phrases with picture cards, gestures, or pointing.',
        'Celebrate every attempt to communicate, not just spoken words.',
      ],
    ),
    _ParentGuideTopic(
      title: 'Education',
      summary: 'Preparing for school meetings, IEPs, and inclusive classroom support.',
      readTime: '6 min read',
      icon: Icons.school_outlined,
      tips: [
        'Write down your child’s strengths, motivators, and sensory triggers before IEP meetings.',
        'Ask how classroom accommodations will be shared across teachers and aides.',
        'Keep a simple notebook or folder to track progress and school notes together.',
      ],
    ),
    _ParentGuideTopic(
      title: 'Therapy Support',
      summary: 'Getting the most out of speech, occupational, and behavioral therapy.',
      readTime: '5 min read',
      icon: Icons.medical_services_outlined,
      tips: [
        'Ask your therapist for 1–2 short activities you can weave into everyday play.',
        'Keep a brief log of small wins or questions between appointments.',
        'Share what works at home so therapists can reinforce the same cues.',
      ],
    ),
    _ParentGuideTopic(
      title: 'Emotional Well-Being',
      summary: 'Helping your child feel safe, understood, and regulated during big feelings.',
      readTime: '4 min read',
      icon: Icons.favorite_outline_rounded,
      tips: [
        'Create a quiet, cozy calm-down corner with preferred sensory tools.',
        'Name feelings gently (“That loud noise felt scary”) to build emotional awareness.',
        'Model slow breathing and stay calm — your steadiness helps your child settle.',
      ],
    ),
    _ParentGuideTopic(
      title: 'Parent Guidance',
      summary: 'Encouragement and simple self-care reminders for parents and caregivers.',
      readTime: '3 min read',
      icon: Icons.volunteer_activism_outlined,
      tips: [
        'Celebrate small progress — steady steps matter more than perfection.',
        'Take short 5-minute resets during busy days to recharge your energy.',
        'Lean on support groups, trusted family, or community respite when you need a hand.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);
    final columns = Responsive.gridColumns(context, mobile: 1, tablet: 2, desktop: 2);

    final filterLabels = ['All', ..._topics.map((t) => t.title)];
    final filtered = _selectedTopic == 'All'
        ? _topics
        : _topics.where((t) => t.title == _selectedTopic).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Parent Tips & Guides')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: ListView(
            padding: padding,
            children: [
              Text(
                'Helpful topics for everyday family care',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppConstants.spaceXs),
              Text(
                'Practical, easy-to-read guides covering daily care, communication, education, therapy, and caregiver well-being.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              Wrap(
                spacing: AppConstants.spaceSm,
                runSpacing: AppConstants.spaceXs,
                children: [
                  for (final label in filterLabels)
                    FilterChip(
                      label: Text(label),
                      selected: _selectedTopic == label,
                      onSelected: (_) => setState(() => _selectedTopic = label),
                    ),
                ],
              ),
              const SizedBox(height: AppConstants.spaceLg),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppConstants.spaceMd,
                  mainAxisSpacing: AppConstants.spaceMd,
                  mainAxisExtent: 280,
                ),
                itemBuilder: (context, index) => _GuideCard(topic: filtered[index]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({required this.topic});

  final _ParentGuideTopic topic;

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
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppConstants.radiusSm),
                  ),
                  child: Icon(topic.icon, color: colors.onPrimaryContainer, size: 22),
                ),
                const SizedBox(width: AppConstants.spaceSm),
                Expanded(
                  child: Text(
                    topic.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  topic.readTime,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Text(
              topic.summary,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppConstants.spaceSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final tip in topic.tips)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Icon(Icons.circle, size: 6, color: colors.primary),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              tip,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
