import 'package:flutter/material.dart';

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Colors.white;
    const accent = Color.fromARGB(255, 245, 115, 28);

    final List<Map<String, dynamic>> downloading = [
      {
        "title": "I respect your choice",
        "genre": "Action",
        "rating": 4.5,
        "progress": 0.6,
        "image": "asset/image/1.jpeg"
      },
      {
        "title": "Broken Man",
        "genre": "Sci-Fi",
        "rating": 4.2,
        "progress": 0.3,
        "image": "asset/image/5.jpeg"
      },
      {
        "title": "No Biggie",
        "genre": "Thriller",
        "rating": 4.8,
        "progress": 0.8,
        "image": "asset/image/6.jpeg"
      },
    ];

    final List<Map<String, dynamic>> downloaded = [
      {
        "title": "Take it off",
        "genre": "Comedy",
        "rating": 4.0,
        "image": "asset/image/1.jpeg"
      },
      {
        "title": "There is no use",
        "genre": "Mystery",
        "rating": 3.8,
        "image": "asset/image/3.jpeg"
      },
      {
        "title": "Twisted situation",
        "genre": "Romance",
        "rating": 4.3,
        "image": "asset/image/2.jpeg"
      },
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: background,
        appBar: AppBar(
          title: const Text(
            "Downloads",
            style: TextStyle(
                color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          backgroundColor: background,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          bottom: const TabBar(
            indicatorColor: accent,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.black54,
            tabs: [
              Tab(text: "Downloading"),
              Tab(text: "Downloaded"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Downloading Tab
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: downloading.length,
              itemBuilder: (context, index) {
                final item = downloading[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(item["image"]),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withOpacity(0.3),
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item["title"],
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 16, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text(item["rating"].toString(),
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 13)),
                            const SizedBox(width: 10),
                            Text(item["genre"],
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                        const Spacer(),
                        // Progress bar
                        LinearProgressIndicator(
                          value: item["progress"],
                          color: accent,
                          backgroundColor: Colors.white24,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "${(item["progress"] * 100).toInt()}% Downloaded",
                          style: const TextStyle(
                              color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Downloaded Tab
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: downloaded.length,
              itemBuilder: (context, index) {
                final item = downloaded[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(item["image"]),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withOpacity(0.25),
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["title"],
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text("Genre: ${item["genre"]}",
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 12)),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.star,
                                    size: 16, color: Colors.orange),
                                const SizedBox(width: 4),
                                Text(item["rating"].toString(),
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 13)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // ✅ Checkmark ribbon
                      const Positioned(
                        top: 8,
                        right: 8,
                        child: Icon(Icons.check_circle,
                            color: Colors.greenAccent, size: 28),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
