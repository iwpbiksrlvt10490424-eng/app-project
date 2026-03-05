class Job {
  const Job({
    required this.id,
    required this.title,
    required this.place,
    required this.pay,
    this.category = '',
    this.description = '',
    this.capacity = 0,
    this.appliedCount = 0,
    this.emoji = '💼',
    this.tags = const [],
    this.date = '',
    this.startTime = '',
    this.endTime = '',
  });

  final String id;
  final String title;
  final String place;
  final int pay;
  final String category;
  final String description;
  final int capacity;
  final int appliedCount;
  final String emoji;
  final List<String> tags;
  final String date;
  final String startTime;
  final String endTime;

  Job copyWith({
    String? id,
    String? title,
    String? place,
    int? pay,
    String? category,
    String? description,
    int? capacity,
    int? appliedCount,
    String? emoji,
    List<String>? tags,
    String? date,
    String? startTime,
    String? endTime,
  }) {
    return Job(
      id: id ?? this.id,
      title: title ?? this.title,
      place: place ?? this.place,
      pay: pay ?? this.pay,
      category: category ?? this.category,
      description: description ?? this.description,
      capacity: capacity ?? this.capacity,
      appliedCount: appliedCount ?? this.appliedCount,
      emoji: emoji ?? this.emoji,
      tags: tags ?? this.tags,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }
}
