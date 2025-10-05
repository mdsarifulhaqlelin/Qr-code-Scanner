class DocumentModel {
  final String title;
  final String content;
  final String fileUrl;

  DocumentModel({
    required this.title,
    required this.content,
    required this.fileUrl,
  });
  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
        title: json['title'] ?? "No Title",
        content: json['content'] ?? "No Content",
        fileUrl: json['fileUrl'] ?? "",
    );
  }

}