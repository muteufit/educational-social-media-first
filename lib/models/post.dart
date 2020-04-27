class PostScheme {
  final String date;
  final String fullName;
  final String title;
  final String body;
  final int likes;
  final int disLikes;
  final String userImageUrl;
  final int id;

  PostScheme({
    this.id,
    this.disLikes,
    this.date,
    this.fullName,
    this.title,
    this.body,
    this.likes,
    this.userImageUrl,
  });
}
