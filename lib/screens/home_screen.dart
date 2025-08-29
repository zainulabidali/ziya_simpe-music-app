import 'package:flutter/material.dart';
import 'package:music_app/screens/playlist_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> playlists = const [
    {
      "title": "Calm Vibes",
      "image": "https://picsum.photos/200/300?random=1"
    },
    {
      "title": "Indie",
      "image": "https://picsum.photos/200/300?random=2"
    },
    {
      "title": "Daily Mix",
      "image": "https://picsum.photos/200/300?random=3"
    },
    {
      "title": "Favorites",
      "image": "https://picsum.photos/200/300?random=4"
    },
  ];

  final List<Map<String, String>> recentSongs = const [
    {
      "title": "Lush Life",
      "artist": "Zara Larsson",
      "image": "https://picsum.photos/100/100?random=5"
    },
    {
      "title": "Dreams",
      "artist": "Fleetwood Mac",
      "image": "https://picsum.photos/100/100?random=6"
    },
    {
      "title": "Shape of You",
      "artist": "Ed Sheeran",
      "image": "https://picsum.photos/100/100?random=7"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search),
                    hintText: "Search",
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Playlists section
              const Text(
                "Playlists",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: playlists.length,
                itemBuilder: (context, index) {
                  final playlist = playlists[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PlaylistDetailsPage(title: playlist["title"]!),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              playlist["image"]!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          playlist["title"]!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Recently Played section
              const Text(
                "Recently Played",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Column(
                children: recentSongs.map((song) {
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(song["image"]!,
                          width: 50, height: 50, fit: BoxFit.cover),
                    ),
                    title: Text(song["title"]!,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(song["artist"]!),
                    trailing: const Icon(Icons.more_vert),
                    onTap: () {
                      // navigate to song player
                    },
                  );
                }).toList(),
              )
            ],
          ),
        ),
      ),
    );
  }
}
