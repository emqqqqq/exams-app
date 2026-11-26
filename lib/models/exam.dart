class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate =>
      '${dateTime.day.toString().padLeft(2, '0')}.'
          '${dateTime.month.toString().padLeft(2, '0')}.'
          '${dateTime.year}';

  String get formattedTime =>
      '${dateTime.hour.toString().padLeft(2, '0')}:'
          '${dateTime.minute.toString().padLeft(2, '0')}';

  String get roomsText => rooms.join(', ');

  String get timeRemaining {
    final diff = dateTime.difference(DateTime.now());
    if (diff.isNegative) return 'Испитот веќе поминал';
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }
}