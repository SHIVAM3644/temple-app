import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class KashiDarshanScreen extends StatefulWidget {
  const KashiDarshanScreen({Key? key}) : super(key: key);

  @override
  State<KashiDarshanScreen> createState() => _KashiDarshanScreenState();
}

class _KashiDarshanScreenState extends State<KashiDarshanScreen> {
  late YoutubePlayerController _controller;
  bool _showPlayer = false;

  @override
  void initState() {
    super.initState();
    const videoUrl = 'https://www.youtube.com/watch?v=q2ySU9gTvAw';
    final videoId = YoutubePlayer.convertUrlToId(videoUrl);
    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? "",
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        isLive: false,
        controlsVisibleAtStart: true,
      ),
    );
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            YoutubePlayer(
              controller: _controller,
              showVideoProgressIndicator: true,
              aspectRatio: 9 / 15,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Live Darshan from Kashi Vishwanath',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            // Reviews Section (Overlayed)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 207,
                margin: const EdgeInsets.only(top: 270),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Devotee reviews',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 12,),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.only(bottom: 30),
                        children: [
                          _buildReview(
                            imagePath: 'assets/images/Ellipse 3591 (1).png',
                            name: 'Rodger Struck',
                            review:
                                'Kashi Vishwanath Temple is one of the holiest Hindu temples dedicated to Lord Shiva, located in Varanasi, Uttar Pradesh, India.',
                          ),
                          const SizedBox(height: 16),
                          _buildReview(
                            imagePath: 'assets/images/Ellipse 3591 (2).png',
                            name: 'Lorri Warf',
                            review:
                                'Kashi Vishwanath Temple is one of the holiest Hindu temples dedicated to Lord Shiva, located in Varanasi, Uttar Pradesh, India.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReview({
    required String imagePath,
    required String name,
    required String review,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(backgroundImage: AssetImage(imagePath), radius: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(review, style: TextStyle(color: Colors.grey[700])),
            ],
          ),
        ),
      ],
    );
  }
}