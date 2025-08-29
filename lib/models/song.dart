class Song {
  final String title;
  final String artist;
  final String imageUrl;
  final String audioUrl; // 🔊 required

  Song({
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.audioUrl,
  });
}
