class Story {
  final String username;
  final String imageUrl;
  final bool isLive;

  const Story({
    required this.username,
    required this.imageUrl,
    this.isLive = false,
  });
}
