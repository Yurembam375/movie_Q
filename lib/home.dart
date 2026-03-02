import 'package:bookfilim/elevatedbttonwidget.dart';
import 'package:bookfilim/moviescreen.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final bool _selected = false;
  String? _selectedGenre;

  int userCoins = 20; // Initial coin balance

  List<String> categories = [
    'Action',
    'Comedy',
    'Drama',
    'Horror',
    'Sci-Fi',
    'Romance',
  ];

  List<Map<String, dynamic>> sliderData = [
    {
      'image': 'asset/image/2.jpeg',
      'name': 'New Movie Title',
      'rating': '4.7',
      'duration': '1h 58m',
      'genre': 'Thriller',
      'coinCost': 20,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/2.mp4?alt=media&token=871c679e-34ec-44f8-acc9-3214b4aa0412',
    },
    {
      'image': 'asset/image/6.jpeg',
      'name':
          'The rookie prep chef‘s true identity shocked everyone... (Part 6)',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 16,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/3.mp4?alt=media&token=086d08cc-0823-4a38-aaef-a26ab3b168de',
    },
    {
      'image': 'asset/image/1.jpeg',
      'name':
          'The rookie prep chef‘s true identity shocked everyone... (Part 7)',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 16,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/4.mp4?alt=media&token=bd8e877b-e3ea-4288-a8d8-b673bdb13dfa',
    },
    {
      'image': 'asset/image/new.jpg',
      'name':
          'The rookie prep chef‘s true identity shocked everyone... (Part 8)',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 16,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/5.mp4?alt=media&token=2800e76f-b102-4eaa-9898-822fdf73a0d5',
    },
    {
      'image': 'asset/image/1.jpeg',
      'name':
          'The rookie prep chef‘s true identity shocked everyone... (Part 9)',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 16,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/6.mp4?alt=media&token=15cec040-ef0f-440e-9123-180f7077ea85',
    },
    {
      'image': 'asset/image/6.jpeg',
      'name': 'NO BIGGIE',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 3,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/7.mp4?alt=media&token=41ea7bcc-d870-472a-ad6c-d200daeb4b82',
    }
  ];

  List<Map<String, dynamic>> movielist = [
    {
      'image': 'asset/image/new.jpg',
      'name': 'Alappuzha Gymkhana',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 16,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/8.mp4?alt=media&token=77075182-c80b-4522-8c46-b750d3656c59',
    },
    {
      'image': 'asset/image/6.jpeg',
      'name': 'The roorkie',
      'rating': '4.2',
      'duration': '1h 45m',
      'genre': 'Comedy',
      'coinCost': 10,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/9.mp4?alt=media&token=e2c73541-d583-4142-8748-32616b120d4b',
    },
    {
      'image': 'asset/image/2.jpeg',
      'name': 'You misunderstood...',
      'rating': '4.8',
      'duration': '2h 10m',
      'genre': 'Sci-Fi',
      'coinCost': 12,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/10.mp4?alt=media&token=517e53b6-4bd3-4eb6-82c1-1590ffed34dd',
    },
    {
      'image': 'asset/image/4.jpeg',
      'name': 'Take it off...',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 3,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/1006(2).mp4?alt=media&token=d836596e-9b52-4df7-83e5-2fec93232d87',
    },
    {
      'image': 'asset/image/5.jpeg',
      'name': 'That adrenaline rush ',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 3,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/1006(2).mp4?alt=media&token=d836596e-9b52-4df7-83e5-2fec93232d87',
    },
    {
      'image': 'asset/image/6.jpeg',
      'name': 'there\'s no use...',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 3,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/4.mp4?alt=media&token=bd8e877b-e3ea-4288-a8d8-b673bdb13dfa',
    },
    {
      'image': 'asset/image/7.jpeg',
      'name': 'Twisted situation you didn’t see coming...',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 3,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/6.mp4?alt=media&token=15cec040-ef0f-440e-9123-180f7077ea85',
    },
    {
      'image': 'asset/image/1.jpeg',
      'name': 'You misunderstood...',
      'rating': '4.5',
      'duration': '2h 15m',
      'genre': 'Action',
      'coinCost': 3,
      'isUnlocked': false,
      'videoUrl':
          'https://firebasestorage.googleapis.com/v0/b/moviebooking-cb614.firebasestorage.app/o/9.mp4?alt=media&token=e2c73541-d583-4142-8748-32616b120d4b',
    },
  ];

  TextEditingController searchController = TextEditingController();
  FocusNode focusNode = FocusNode();
  List<String> filteredSuggestions = [];

  @override
  void initState() {
    super.initState();
    searchController.addListener(() {
      filterSuggestions(searchController.text);
    });
    filteredSuggestions = categories; // show all by default
  }

  void filterSuggestions(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredSuggestions = categories;
      } else {
        filteredSuggestions = categories
            .where((category) =>
                category.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void unlockMovie(int index) {
    int cost = sliderData[index]['coinCost'];
    if (userCoins >= cost) {
      setState(() {
        userCoins -= cost;
        sliderData[index]['isUnlocked'] = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Unlocked: ${sliderData[index]['name']}")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Not enough coins")),
      );
    }
  }

  void launchUPIPayment() async {
    const String upiUrl =
        'upi://pay?pa=digital21@indianbk&pn=Audiokumbh&mc=5732&aid=uGICAgIDn98OpSw&tr=BCR2DN6T37O6DB3Q';
    launchUrl(
      Uri.parse(upiUrl),
      mode: LaunchMode.externalApplication,
    );
  }

  void _showAddCoinsDialog(BuildContext context) {
    final TextEditingController coinController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color.fromARGB(255, 54, 39, 28),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text(
            'Add Coins',
            style: TextStyle(color: Colors.black),
          ),
          content: TextField(
            controller: coinController,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Enter number of coins',
              hintStyle: TextStyle(color: Colors.white54),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white24),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.amber),
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel', style: TextStyle(color: Colors.red)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Add', style: TextStyle(color: Colors.amber)),
              onPressed: () {
                final enteredCoins = int.tryParse(coinController.text);
                if (enteredCoins != null && enteredCoins > 0) {
                  setState(() {
                    userCoins += enteredCoins;
                  });
                  Navigator.of(context).pop();
                  launchUPIPayment();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Added $enteredCoins coins!'),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Enter a valid number'),
                    ),
                  );
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 246, 243, 240),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 236, 233, 231),
        elevation: 0,
        title: Row(
          children: [
            const Text('Home',
                style: TextStyle(
                    color: Colors.black, fontWeight: FontWeight.bold)),
            const Spacer(),
            const Icon(Icons.notifications, color: Colors.black),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => _showAddCoinsDialog(context),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    '$userCoins',
                    style: const TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search
              Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(
                      255, 240, 240, 242), // Slightly darker grey
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1), // Soft shadow
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  focusNode: focusNode,
                  style: const TextStyle(color: Colors.black87),
                  decoration: const InputDecoration(
                    hintText: 'Search movies or categories...',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Suggestions
              if (focusNode.hasFocus || searchController.text.isNotEmpty)
                ...filteredSuggestions.map((category) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: GestureDetector(
                      onTap: () {
                        searchController.text = category;
                        FocusScope.of(context).unfocus();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          category,
                          style: const TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 20),
              const Text('Genres',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((genre) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: CustomButton(
                        text: genre,
                        backgroundColor: _selectedGenre == genre
                            ? Colors.amber
                            : const Color.fromARGB(255, 245, 115, 28),
                        textColor: _selectedGenre == genre
                            ? Colors.black
                            : Colors.white,
                        onPressed: () {
                          setState(() {
                            _selectedGenre = genre;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(
                height: 30,
              ),

              // Carousel
              CarouselSlider(
                options: CarouselOptions(
                  height: 300.0, // Increased height
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.5, // Decreased width
                  autoPlayInterval: const Duration(seconds: 3),
                ),
                items: sliderData.asMap().entries.map((entry) {
                  int index = entry.key;
                  Map<String, dynamic> movie = entry.value;
                  return Builder(
                    builder: (BuildContext context) {
                      return Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              movie['image'],
                              fit: BoxFit.cover,
                              // Match viewportFraction width and carousel height
                              width: MediaQuery.of(context).size.width * 0.5,
                              height: 300,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.transparent, Colors.black87],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    movie['name'],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(Icons.star,
                                          color: Colors.yellow[700], size: 16),
                                      const SizedBox(width: 4),
                                      const Text("Rating: ",
                                          style:
                                              TextStyle(color: Colors.white70)),

                                      Text(movie['rating'],
                                          style: const TextStyle(
                                              color: Colors.yellow)),

                                      // Text(
                                      //   '${movie['coinCost']} Coins',
                                      //   style: const TextStyle(
                                      //       color: Colors.red,
                                      //       fontSize: 12,
                                      //       fontWeight: FontWeight.w600),
                                      // ),
                                      // const SizedBox(width: 6),
                                      // const Icon(Icons.schedule,
                                      //     color: Colors.white70, size: 16),
                                      // const SizedBox(width: 4),

                                      const Spacer(),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: movie['isUnlocked']
                                              ? Colors.green
                                              : const Color.fromARGB(
                                                  255, 255, 139, 14),
                                        ),
                                        onPressed: movie['isUnlocked']
                                            ? () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        VideoPlayerScreen(
                                                      videoUrl:
                                                          movie['videoUrl'],
                                                    ),
                                                  ),
                                                );
                                              }
                                            : () => unlockMovie(index),
                                        child: Text(movie['isUnlocked']
                                            ? 'Watch'
                                            : 'Unlock'),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              // Genres
              // const Text('Genres',
              //     style: TextStyle(color: Colors.black, fontSize: 20)),
              // const SizedBox(height: 10),
              // SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   child: Row(
              //     children: categories.map((genre) {
              //       return Padding(
              //         padding: const EdgeInsets.symmetric(horizontal: 5),
              //         child: CustomButton(
              //           text: genre,
              //           backgroundColor: _selectedGenre == genre
              //               ? Colors.amber
              //               : const Color.fromARGB(255, 245, 115, 28),
              //           textColor: _selectedGenre == genre
              //               ? Colors.black
              //               : Colors.white,
              //           onPressed: () {
              //             setState(() {
              //               _selectedGenre = genre;
              //             });
              //           },
              //         ),
              //       );
              //     }).toList(),
              //   ),
              // ),

              // Top Picks with Watch + image fill
              const SizedBox(height: 20),
              const Text('Top Picks',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const SizedBox(height: 20),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.75,
                children: movielist.asMap().entries.map((entry) {
                  final int index = entry.key; // <-- index available now
                  final Map<String, dynamic> movie = entry.value;

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VideoPlayerScreen(
                            videoUrl: movie['videoUrl'],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Stack(
                        children: [
                          // Poster fills the entire tile
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: SizedBox.expand(
                              child: Image.asset(
                                movie['image'],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Center play overlay
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.play_arrow,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ),

                          // Bottom gradient info + Watch button
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 8),
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black87],
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          movie['name'],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Color.fromARGB(
                                                  255, 255, 139, 14),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              movie['rating'],
                                              style: const TextStyle(
                                                  color: Colors.yellow,
                                                  fontSize: 12),
                                            ),
                                            const SizedBox(width: 8),
                                            const Icon(Icons.schedule,
                                                color: Colors.white70,
                                                size: 12),
                                            const SizedBox(width: 4),
                                            Text(
                                              '${movie['coinCost']} Coins',
                                              style: const TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                          255, 255, 139, 14),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 8),
                                      minimumSize: Size.zero,
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              VideoPlayerScreen(
                                            videoUrl: movie['videoUrl'],
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Watch',
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.black),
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
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
