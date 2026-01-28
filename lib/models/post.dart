class Post {
  final String username;
  final String description;
  final String profileImage;
  final String postImageUrl;
  final int likes;
  final String datePublished;

  const Post({
    required this.username,
    required this.description,
    required this.profileImage,
    required this.postImageUrl,
    required this.likes,
    required this.datePublished,
  });
}
