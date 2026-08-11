class Article {
  final int userId;
  final int id;
  final String title;
  final String body;
  final String imagePath;

  Article({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    required this.imagePath,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
      imagePath: json['imagePath'] ?? '',
    );
  }
}