class NewsModel {
  final int id;
  final String title;
  final String summary;
  final String image;
  final String category;
  final String author;

  NewsModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.image,
    required this.category,
    required this.author,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      title: json['title'],
      summary: json['summary'],
      image: json['image'],
      category: json['category'],
      author: json['author']
    );
  }
}