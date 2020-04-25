class PostScheme {
  final String date;
  final String fullName;
  final String title;
  final String body;
  final int likes;
  final int disLikes;
  final String userImageUrl;
  final String userId;

  PostScheme({
    this.userId,
    this.disLikes,
    this.date,
    this.fullName,
    this.title,
    this.body,
    this.likes,
    this.userImageUrl,
  });
}
