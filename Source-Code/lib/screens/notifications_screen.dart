import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../utils/responsive.dart';

enum _NotificationType {
  booking('Booking Confirmation', Icons.event_available_rounded),
  appointment('Appointment Update', Icons.calendar_today_rounded),
  reminder('Reminder', Icons.notifications_active_outlined),
  announcement('Announcement', Icons.campaign_outlined);

  const _NotificationType(this.label, this.icon);
  final String label;
  final IconData icon;
}

class _DemoNotification {
  const _DemoNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.dateLabel,
    this.isRead = false,
  });

  final String id;
  final _NotificationType type;
  final String title;
  final String message;
  final String dateLabel;
  final bool isRead;

  _DemoNotification copyWith({bool? isRead}) => _DemoNotification(
        id: id,
        type: type,
        title: title,
        message: message,
        dateLabel: dateLabel,
        isRead: isRead ?? this.isRead,
      );
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Local demo notifications (used when push notification services are unavailable).
  List<_DemoNotification> _notifications = const [
    _DemoNotification(
      id: 'n1',
      type: _NotificationType.booking,
      title: 'Booking Confirmed · SP-2026-4102',
      message:
          'Your Speech Therapy Session at BrightSteps Therapy Centre is confirmed for Thu, Jan 2 at 10:00 AM.',
      dateLabel: 'Dec 30, 2026 · 9:15 AM',
    ),
    _DemoNotification(
      id: 'n2',
      type: _NotificationType.reminder,
      title: 'Upcoming Routine Reminder',
      message:
          'Sensory break & stretching is scheduled for 11:30 AM today.',
      dateLabel: 'Dec 30, 2026 · 8:00 AM',
    ),
    _DemoNotification(
      id: 'n3',
      type: _NotificationType.appointment,
      title: 'Appointment Time Updated',
      message:
          'Your Occupational Therapy Check-in with Jordan Lee is now confirmed for Mon, Jan 6 at 2:15 PM.',
      dateLabel: 'Dec 28, 2026 · 4:40 PM',
      isRead: true,
    ),
    _DemoNotification(
      id: 'n4',
      type: _NotificationType.announcement,
      title: 'New Parent Support Guides Added',
      message:
          'Explore fresh tips on daily care, communication, and IEP meeting preparation in Parent Guides.',
      dateLabel: 'Dec 26, 2026 · 11:00 AM',
      isRead: true,
    ),
  ];

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  void _markAsRead(String id) {
    setState(() {
      _notifications = [
        for (final item in _notifications)
          if (item.id == id) item.copyWith(isRead: true) else item,
      ];
    });
  }

  void _markAllRead() {
    setState(() {
      _notifications = [
        for (final item in _notifications) item.copyWith(isRead: true),
      ];
    });
  }

  void _remove(String id) {
    setState(() {
      _notifications = _notifications.where((item) => item.id != id).toList();
    });
  }

  void _clearAll() {
    setState(() => _notifications = []);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final padding = Responsive.pagePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _unreadCount > 0 ? 'Notifications ($_unreadCount)' : 'Notifications',
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
          if (_notifications.isNotEmpty)
            IconButton(
              tooltip: 'Clear all notifications',
              onPressed: _clearAll,
              icon: const Icon(Icons.delete_sweep_outlined),
            ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: padding,
            children: [
              Container(
                padding: const EdgeInsets.all(AppConstants.spaceMd),
                decoration: BoxDecoration(
                  color: colors.secondaryContainer.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: colors.onSecondaryContainer,
                      size: 20,
                    ),
                    const SizedBox(width: AppConstants.spaceSm),
                    Expanded(
                      child: Text(
                        'Showing local demo notifications while push notification services are unavailable.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.spaceMd),
              if (_notifications.isEmpty)
                Card(
                  color: colors.surface,
                  child: Padding(
                    padding: const EdgeInsets.all(AppConstants.spaceXl),
                    child: Column(
                      children: [
                        Icon(
                          Icons.notifications_none_rounded,
                          size: 40,
                          color: colors.onSurfaceVariant,
                        ),
                        const SizedBox(height: AppConstants.spaceSm),
                        Text(
                          'You’re all caught up!',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'No notifications to show right now.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                for (final item in _notifications)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppConstants.spaceSm),
                    child: Card(
                      color: item.isRead
                          ? colors.surface
                          : colors.primaryContainer.withValues(alpha: 0.45),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _markAsRead(item.id),
                        child: Padding(
                          padding: const EdgeInsets.all(AppConstants.spaceMd),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: item.isRead
                                      ? colors.surfaceContainerHighest
                                      : colors.primaryContainer,
                                  borderRadius: BorderRadius.circular(
                                      AppConstants.radiusSm),
                                ),
                                child: Icon(
                                  item.type.icon,
                                  color: item.isRead
                                      ? colors.onSurfaceVariant
                                      : colors.onPrimaryContainer,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: AppConstants.spaceMd),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        if (!item.isRead) ...[
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: BoxDecoration(
                                              color: colors.primary,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                        ],
                                        Text(
                                          item.type.label,
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: colors.primary,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.title,
                                      style:
                                          theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: item.isRead
                                            ? FontWeight.w600
                                            : FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.message,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.dateLabel,
                                      style:
                                          theme.textTheme.labelSmall?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'Clear notification',
                                onPressed: () => _remove(item.id),
                                icon: const Icon(Icons.close_rounded, size: 18),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
