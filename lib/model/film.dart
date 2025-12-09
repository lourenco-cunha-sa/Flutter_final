class Film {
  final String id;
  final String title;
  final String image;
  bool isFavorite;

  Film({
    required this.id,
    required this.title,
    required this.image,
    this.isFavorite = false,
  });

  factory Film.fromJson(Map<String, dynamic> json) {
    return Film(
      id: json['id'],
      title: json['title'],
      image: json['image'],
    );
  }
}