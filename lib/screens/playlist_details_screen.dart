import 'package:flutter/material.dart';
import 'package:music_app/screens/song_player_screen.dart';

class PlaylistDetailsPage extends StatelessWidget {
  final String title;
  const PlaylistDetailsPage({super.key, required this.title});

  final List<Map<String, String>> songs = const [
    {
      "title": "Lush Life",
      "artist": "Zara Larsson",
      "image": "https://picsum.photos/100/100?random=8"
    },
    {
      "title": "Dreams",
      "artist": "Fleetwood Mac",
      "image": "https://picsum.photos/100/100?random=9"
    },
    {
      "title": "Shape of You",
      "artist": "Ed Sheeran",
      "image": "https://picsum.photos/100/100?random=10"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: ListView.separated(
        itemCount: songs.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final song = songs[index];
          return ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                song["image"]!,
                width: 55,
                height: 55,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              song["title"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(song["artist"]!,
                style: const TextStyle(color: Colors.grey)),
            trailing: const Icon(Icons.more_vert),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SongPlayerPage(
                    title: song["title"]!,
                    artist: song["artist"]!,
                    imageUrl: song["image"]!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
