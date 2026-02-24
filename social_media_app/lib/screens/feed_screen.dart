import 'package:flutter/material.dart';
import '../models/verse_model.dart';
import '../services/api_service.dart';
import '../widgets/post_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final VerseApiService _apiService = VerseApiService();
  late Future<List<VersePost>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  void _loadPosts() {
    _postsFuture = _apiService.fetchVerses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BibleShare", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25, color: Colors.white)),
        actions: [
          IconButton(icon: const Icon(Icons.add_box_outlined, color: Colors.white), onPressed: () {}),
          IconButton(icon: const Icon(Icons.favorite_border, color: Colors.white), onPressed: () {}),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            setState(() { _loadPosts(); });
            await Future.delayed(const Duration(seconds: 1));
          },
          child: CustomScrollView(
            slivers: [
              // Stories
              SliverToBoxAdapter(
                child: Container(
                  height: 110,
                  color: Colors.black,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(colors: [Colors.pink, Colors.orange]),
                              ),
                              child: CircleAvatar(
                                radius: 32,
                                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=$index'),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text("Story $index", style: const TextStyle(color: Colors.white, fontSize: 11)),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Posts
              FutureBuilder<List<VersePost>>(
                future: _postsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SliverFillRemaining(child: Center(child: CircularProgressIndicator(color: Colors.white)));
                  } else if (snapshot.hasData) {
                    final posts = snapshot.data!;
                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                            (context, index) => PostCard(post: posts[index]),
                        childCount: posts.length,
                      ),
                    );
                  }
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.video_library_outlined), label: "Reels"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: "Shop"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}