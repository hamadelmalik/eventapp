class EventData {
   String? eventId;
  final String title;
  final String description;
  final String categoryId;
  final String imageUrl;
  final DateTime? selectedDate;
  final String? location;
   bool isFavourite;

  EventData({
    this.eventId,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.imageUrl,
    this.selectedDate,
    this.location,
    this.isFavourite = false,
  });

  EventData fromFirestore(Map<String, dynamic> json) {
    return EventData(
      eventId: json['eventId'],
      title: json['title'],
      description: json['description'],
      categoryId: json['categoryId'],
      imageUrl: json['imageUrl'],
      selectedDate: DateTime.fromMicrosecondsSinceEpoch(json['imageUrl']),
      isFavourite: json['isFavourite'],
    );
  }

  factory EventData.fromFirestore(Map<String, dynamic> json) {
    return EventData(
      eventId: json['eventId'],
      title: json['title'],
      description: json['description'],
      categoryId: json['categoryId'],
      imageUrl: json['imageUrl'],
      selectedDate: json['selectedDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['selectedDate'])
          : null,
      location: json['location'],
      isFavourite: json['isFavourite'] ?? false,
    );
  }
  Map<String, dynamic> toFirestore() {
    return {
      'eventId': eventId,
      'title': title,
      'description': description,
      'categoryId': categoryId,
      'imageUrl': imageUrl,
      'selectedDate': selectedDate?.millisecondsSinceEpoch,
      'location': location,
      'isFavourite': isFavourite,
    };
  }
}

