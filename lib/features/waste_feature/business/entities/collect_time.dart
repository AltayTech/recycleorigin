class CollectTime {
  final String time;
  final String day;
  final String collect_done_time;

  /// Exact pickup date as `YYYY-MM-DD`. `day` is only a label without a
  /// year ("Friday 2 January"), so the backend needs this to file a pickup
  /// booked in December for January under the right year.
  final String scheduled_on;

  CollectTime({
    this.time = '',
    this.day = '',
    this.collect_done_time = '',
    this.scheduled_on = '',
  });

  factory CollectTime.fromJson(Map<String, dynamic> parsedJson) {
    return CollectTime(
      time: parsedJson['time'],
      day: parsedJson['day'],
      collect_done_time: parsedJson['collect_done_time'],
      scheduled_on: parsedJson['scheduled_on'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'day': day,
      'collect_done_time': collect_done_time,
      if (scheduled_on.isNotEmpty) 'scheduled_on': scheduled_on,
    };
  }
}
