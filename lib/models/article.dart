class Article {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String publishDate;

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.publishDate,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    // Generate a mock image and date since jsonplaceholder doesn't have them
    final mockImageUrl = 'https://picsum.photos/seed/${json['id']}/400/200';
    
    // Create a mock date, e.g., slightly in the past relative to ID
    final now = DateTime.now();
    final mockDate = now.subtract(Duration(days: json['id'] % 30, hours: json['id'] % 24));
    
    return Article(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      description: json['body'] ?? 'No Content',
      imageUrl: mockImageUrl,
      publishDate: '${mockDate.day}/${mockDate.month}/${mockDate.year}',
    );
  }
}
