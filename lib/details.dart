import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  const Details({super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  final backgroundColor = const Color(0xFFFFFFFF); // white background

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  const Icon(Icons.share, color: Colors.black),
                ],
              ),
            ),

            // Banner + detail stack
            Expanded(
              child: Stack(
                children: [
                  // Banner
                  Container(
                    height: 250,
                    width: double.infinity,
                    color: const Color.fromARGB(255, 154, 145, 145), // keep banner color
                    child: const Center(
                      child: Text(
                        "Movie Banner",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),

                  // Details container
                  Positioned(
                    top: 200,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Movie Title
                            const Text(
                              "I respect your choice",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),

                            // Meta info row
                            const Row(
                              children: [
                                Icon(Icons.timer, color: Colors.black54, size: 18),
                                SizedBox(width: 4),
                                Text("2h 15m", style: TextStyle(color: Colors.black54)),
                                SizedBox(width: 12),
                                Icon(Icons.category, color: Colors.black54, size: 18),
                                SizedBox(width: 4),
                                Text("Action", style: TextStyle(color: Colors.black54)),
                                SizedBox(width: 12),
                                Icon(Icons.star, color: Colors.amber, size: 18),
                                SizedBox(width: 4),
                                Text("4.5", style: TextStyle(color: Colors.black54)),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // Watch Now button
                            SizedBox(
                              height: 40,
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => print("Watch Now Pressed"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange, // orange button
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  "▶ Watch Now",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Description
                            const Text(
                              "In a post-apocalyptic world, a group of unlikely heroes embark on a daring mission to save humanity. Packed with suspense, action, and emotional moments.",
                              style: TextStyle(color: Colors.black87, height: 1.5),
                            ),
                            const SizedBox(height: 24),

                            // Actors Section
                            SizedBox(
                              height: 90,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: List.generate(5, (index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 12),
                                    child: Column(
                                      children: [
                                        CircleAvatar(
                                          radius: 28,
                                          backgroundImage: AssetImage(
                                              'asset/image/actor${index + 1}.jpg'),
                                        ),
                                        const SizedBox(height: 6),
                                        const Text(
                                          "Actor Name",
                                          style: TextStyle(
                                              color: Colors.black, fontSize: 12),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Episodes Section
                            const Text(
                              "   Episodes",
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),

                            // Episode List
                            Column(
                              children: List.generate(4, (index) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF0F0F0), // light gray for contrast
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Episode ${index + 1}",
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            const SizedBox(height: 4),
                                            const Text(
                                              "Duration: 24 min",
                                              style: TextStyle(
                                                  color: Colors.black54, fontSize: 12),
                                            )
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () =>
                                            print("Play Episode ${index + 1}"),
                                        icon: const Icon(
                                          Icons.play_circle_fill,
                                          color: Colors.orange, // orange icon
                                          size: 30,
                                        ),
                                      )
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
