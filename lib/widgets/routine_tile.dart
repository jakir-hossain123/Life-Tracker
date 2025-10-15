class Routine {
  String id;
  String userId;
  String title;

  int minuteSpent;
  DateTime date;
  bool shared;

  Routine({
    required this.id,
    required this.userId,
    required this.title,
    required this.minuteSpent,
    required this.date,
    required this.shared
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'minuteSpent': minuteSpent,
      'date': date,
      'shared': shared
    };
  }
  factory Routine.fromMap(Map<String,dynamic> map) {
    return Routine(
        id: map['id'],
        userId:map['userId'] ,
        title: map['title'],
        minuteSpent: map['minuteSpent'] ,
        date: map['date'] ,
        shared: map['shared']
    );

  }
}
