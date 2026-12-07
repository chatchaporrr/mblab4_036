/// Data model representing an activity item passed between screens.
class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.status,
  });

  final String id;
  final String title;
  final String status;
}

/// Mock activity records for testing navigation and data passing.
final List<Activity> mockActivities = [
  const Activity(id: '1', title: 'Leadership Camp 2025', status: 'Approved'),
  const Activity(id: '2', title: 'AI Workshop', status: 'Pending'),
  const Activity(id: '3', title: 'Volunteer Project', status: 'Rejected'),
];
