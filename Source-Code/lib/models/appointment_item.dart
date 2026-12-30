class AppointmentItem {
  const AppointmentItem({
    required this.id,
    required this.title,
    required this.specialist,
    required this.dateLabel,
    required this.timeLabel,
    required this.location,
  });

  final String id;
  final String title;
  final String specialist;
  final String dateLabel;
  final String timeLabel;
  final String location;
}
