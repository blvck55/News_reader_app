import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const HomePage(),
    );
  }
}

// ---------------- HOME PAGE ----------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News Reader")),
      drawer: const AppDrawer(),
      body: const Center(
        child: Text(
          "Welcome to BLVCK NEWS 📰",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}

// ---------------- DRAWER ----------------
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color.fromARGB(255, 243, 33, 33)),
            child: Text(
              "News Categories",
              style: TextStyle(color: Color.fromARGB(214, 255, 203, 203), fontSize: 24),
            ),
          ),

          // BUSINESS
          ListTile(
            leading: const Icon(Icons.business),
            title: const Text("Business"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewsPage(
                  title: "Business News",
                  image: "https://images.pexels.com/photos/6285079/pexels-photo-6285079.jpeg",
                  description:
                      "Stock markets saw significant growth today as major companies reported strong earnings.",
                )),
              );
            },
          ),

          // SPORTS
          ListTile(
            leading: const Icon(Icons.sports_soccer),
            title: const Text("Sports"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewsPage(
                  title: "Sports News",
                  image: "https://images.pexels.com/photos/34049622/pexels-photo-34049622.jpeg",
                  description:
                      "The national team secured a thrilling victory in the final minutes of the match.",
                )),
              );
            },
          ),

          // TECHNOLOGY
          ListTile(
            leading: const Icon(Icons.computer),
            title: const Text("Technology"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewsPage(
                  title: "Tech News",
                  image: "https://images.pexels.com/photos/34624327/pexels-photo-34624327.jpeg",
                  description:
                      "A new smartphone was released today featuring advanced AI capabilities.",
                )),
              );
            },
          ),

          // HEALTH
          ListTile(
            leading: const Icon(Icons.health_and_safety),
            title: const Text("Health"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NewsPage(
                  title: "Health News",
                  image: "https://images.pexels.com/photos/19825309/pexels-photo-19825309.jpeg",
                  description:
                      "Experts recommend regular exercise and a balanced diet for better health.",
                )),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ---------------- NEWS PAGE ----------------
class NewsPage extends StatelessWidget {
  final String title;
  final String image;
  final String description;

  const NewsPage({
    super.key,
    required this.title,
    required this.image,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(image),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                description,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}