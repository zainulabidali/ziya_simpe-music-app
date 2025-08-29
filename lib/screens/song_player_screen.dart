import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/music_provider.dart';

class SongPlayerPage extends StatelessWidget {
  final String title;
  final String artist;
  final String imageUrl;

  const SongPlayerPage({
    super.key,
    required this.title,
    required this.artist,
    this.imageUrl = "https://picsum.photos/400/400", // placeholder
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MusicProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text("Now Playing"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(imageUrl, height: 300, fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            Text(title,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(artist, style: const TextStyle(fontSize: 18, color: Colors.grey)),
            const SizedBox(height: 30),
            Slider(
              value: 60,
              min: 0,
              max: 180,
              onChanged: (val) {},
              activeColor: Colors.black,
              inactiveColor: Colors.grey.shade300,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("2:10"),
                Text("3:39"),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    icon: const Icon(Icons.skip_previous, size: 40),
                    onPressed: () {}),
                const SizedBox(width: 20),
                IconButton(
                  icon: Icon(
                    provider.isPlaying
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    size: 70,
                  ),
                  onPressed: provider.togglePlay,
                ),
                const SizedBox(width: 20),
                IconButton(
                    icon: const Icon(Icons.skip_next, size: 40),
                    onPressed: () {}),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
