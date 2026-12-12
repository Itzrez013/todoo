class Activity {
  final String title;
  final int hour;
  final int minute;
  final bool notify;

  Activity({
    required this.title,
    required this.hour,
    required this.minute,
    required this.notify,
  });

  // Convert Object to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'hour': hour,
      'minute': minute,
      'notify': notify,
    };
  }

  // Convert JSON to Object
  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      title: json['title'],
      hour: json['hour'],
      minute: json['minute'],
      notify: json['notify'],
    );
  }
}