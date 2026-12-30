class ResourceItem {
  const ResourceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.readTime,
    this.isSaved = false,
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final String readTime;
  final bool isSaved;

  ResourceItem copyWith({
    String? id,
    String? title,
    String? category,
    String? summary,
    String? readTime,
    bool? isSaved,
  }) {
    return ResourceItem(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      summary: summary ?? this.summary,
      readTime: readTime ?? this.readTime,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
