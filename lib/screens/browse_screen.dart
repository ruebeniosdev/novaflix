import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  static const _categories = [
    Category(
      name: 'Trending Now',
      movies: [
        Movie(
          title: 'Titan',
          genre: 'Sci-Fi Thriller',
          year: 2024,
          maturity: 'PG-13',
          duration: '1h 58m',
          matchPercent: 98,
          description:
              'When a signal from deep space repeats a single name, a young '
              'engineer races to decode it before the world does.',
          color: Color(0xFF6C4FA1),
        ),
        Movie(
          title: 'Echo',
          genre: 'Drama',
          year: 2023,
          maturity: 'PG-13',
          duration: '2h 4m',
          matchPercent: 94,
          description:
              'A musician haunted by silence must find her voice again after '
              'a tragedy reshapes everything she believed.',
          color: Color(0xFF1F6F5C),
        ),
        Movie(
          title: 'Nova',
          genre: 'Action',
          year: 2024,
          maturity: 'R',
          duration: '1h 46m',
          matchPercent: 91,
          description:
              'An elite pilot is pulled back into service when a rogue '
              'satellite threatens every city on Earth.',
          color: Color(0xFF8C3A4D),
        ),
        Movie(
          title: 'Ripple',
          genre: 'Mystery',
          year: 2022,
          maturity: 'TV-MA',
          duration: '1h 52m',
          matchPercent: 89,
          description:
              'Each time the lake freezes, a new clue appears — and someone '
              'in town is not who they claim to be.',
          color: Color(0xFF2E5C8A),
        ),
      ],
    ),
    Category(
      name: 'Popular on NovaFlix',
      movies: [
        Movie(
          title: 'Volt',
          genre: 'Action',
          year: 2023,
          maturity: 'PG-13',
          duration: '1h 39m',
          matchPercent: 96,
          description:
              'A street racer turned courier must outrun both the law and a '
              'syndicate hunting a stolen prototype battery.',
          color: Color(0xFFA6792D),
        ),
        Movie(
          title: 'Kairos',
          genre: 'Romance',
          year: 2024,
          maturity: 'PG-13',
          duration: '1h 44m',
          matchPercent: 92,
          description:
              'Two strangers keep meeting at the same minute every day — until '
              'one of them stops showing up.',
          color: Color(0xFF2E7D4F),
        ),
        Movie(
          title: 'Zenith',
          genre: 'Fantasy',
          year: 2021,
          maturity: 'PG-13',
          duration: '2h 11m',
          matchPercent: 88,
          description:
              'At the edge of a dying kingdom, a mapmaker discovers cities '
              'that exist only on nights with no moon.',
          color: Color(0xFF6E2E63),
        ),
        Movie(
          title: 'Orbit',
          genre: 'Documentary',
          year: 2024,
          maturity: 'TV-PG',
          duration: '1h 28m',
          matchPercent: 85,
          description:
              'A year aboard the last crewed station before decommission, '
              'told through journals and mission logs.',
          color: Color(0xFF2E5C8A),
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final featured = _categories.first.movies.first;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildBanner(context, featured)),
            for (final category in _categories)
              SliverToBoxAdapter(
                child: _buildRow(context, category.name, category.movies),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          NFLogo(fontSize: 22),
          Row(
            children: [
              Icon(Icons.cast, color: Colors.white, size: 22),
              SizedBox(width: 16),
              CircleAvatar(
                radius: 14,
                backgroundColor: NFColors.red,
                child: Text(
                  'M',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBanner(BuildContext context, Movie movie) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/detail', arguments: movie),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [movie.color, Color.lerp(movie.color, Colors.black, 0.45)!],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),
              Text(
                movie.title.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                movie.genre,
                style: const TextStyle(color: NFColors.grey, fontSize: 12),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.play_arrow,
                      color: Colors.black,
                      size: 20,
                    ),
                    label: const Text('Play'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.white, size: 20),
                    label: const Text('My List'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 40),
                      backgroundColor: NFColors.surfaceLight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      side: BorderSide.none,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(BuildContext context, String title, List<Movie> movies) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                return GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, '/detail', arguments: movie),
                  child: Container(
                    width: 90,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: movie.color,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Text(
                            movie.title.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            'NOVAFLIX',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
