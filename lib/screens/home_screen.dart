import 'package:flutter/material.dart';
import '../theme.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class HomeItem {
  final String title;
  final Color color;
  const HomeItem(this.title, this.color);
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  static const _heroBlue = Color(0xFF2D4563);
  static const _profilePurple = Color(0xFF6C4FA1);

  final trending = const [
    HomeItem('Titan', Color(0xFF6C4FA1)),
    HomeItem('Echo', Color(0xFF1F6F5C)),
    HomeItem('Nova', Color(0xFF8C3A4D)),
    HomeItem('Ripple', Color(0xFF2E5C8A)),
  ];

  final popular = const [
    HomeItem('Volt', Color(0xFFA6792D)),
    HomeItem('Kairos', Color(0xFF2E7D4F)),
    HomeItem('Zenith', Color(0xFF6E2E63)),
    HomeItem('Orbit', Color(0xFF2E5C8A)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildBanner(context)),
            SliverToBoxAdapter(
              child: _buildRow('Trending Now', trending, context),
            ),
            SliverToBoxAdapter(
              child: _buildRow('Popular on NovaFlix', popular, context),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 88)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const NFLogo(fontSize: 22),
          Row(
            children: [
              Icon(Icons.cast, color: Colors.white.withValues(alpha: 0.9), size: 22),
              const SizedBox(width: 18),
              CircleAvatar(
                radius: 14,
                backgroundColor: _profilePurple,
                child: const Text(
                  'M',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBanner(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const DetailScreen(title: 'Shadow Protocol'),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        height: 196,
        decoration: BoxDecoration(
          color: _heroBlue,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'SHADOW\nPROTOCOL',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  height: 1.05,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Thriller · Action · Suspense',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _HeroButton(
                    label: 'Play',
                    icon: Icons.play_arrow,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    onPressed: () {},
                  ),
                  const SizedBox(width: 10),
                  _HeroButton(
                    label: 'My List',
                    icon: Icons.add,
                    backgroundColor: const Color(0xFF3A3A3A),
                    foregroundColor: Colors.white,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  _MovieRowMetrics _rowMetrics(BuildContext context, int itemCount) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    const sidePadding = 16.0;
    const gap = 12.0;
    const minCardWidth = 84.0;
    const maxCardWidth = 280.0;

    final usableWidth = screenWidth - (sidePadding * 2);
    final fillRow = screenWidth >= 600;

    final double cardWidth;
    if (fillRow) {
      cardWidth = ((usableWidth - (gap * (itemCount - 1))) / itemCount)
          .clamp(minCardWidth, maxCardWidth);
    } else {
      const visibleCards = 3.15;
      cardWidth =
          ((usableWidth - (gap * (visibleCards.ceil() - 1))) / visibleCards)
              .clamp(minCardWidth, 168.0);
    }

    final cardHeight = fillRow
        ? cardWidth * 1.32
        : (cardWidth * 1.32).clamp(110.0, 220.0);
    final borderRadius = cardWidth * 0.0625;

    return _MovieRowMetrics(
      sidePadding: sidePadding,
      gap: gap,
      cardWidth: cardWidth,
      cardHeight: cardHeight,
      borderRadius: borderRadius,
      titleSize: (cardWidth * 0.135).clamp(11.0, 18.0),
      watermarkSize: (cardWidth * 0.083).clamp(7.0, 11.0),
      sectionTitleSize: screenWidth < 360 ? 15.0 : 16.0,
      fillRow: fillRow,
    );
  }

  Widget _buildRow(String title, List<HomeItem> items, BuildContext context) {
    final metrics = _rowMetrics(context, items.length);

    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: metrics.sidePadding),
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: metrics.sectionTitleSize,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: metrics.gap + 2),
          if (metrics.fillRow)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: metrics.sidePadding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (int i = 0; i < items.length; i++) ...[
                    if (i > 0) SizedBox(width: metrics.gap),
                    Expanded(
                      child: _MoviePosterCard(
                        item: items[i],
                        metrics: metrics,
                        expand: true,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DetailScreen(title: items[i].title),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            )
          else
            SizedBox(
              height: metrics.cardHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: metrics.sidePadding),
                itemCount: items.length,
                separatorBuilder: (context, index) =>
                    SizedBox(width: metrics.gap),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _MoviePosterCard(
                    item: item,
                    metrics: metrics,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(title: item.title),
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

  Widget _buildBottomNav() {
    final items = [
      (icon: Icons.home_rounded, label: 'Home'),
      (icon: Icons.search, label: 'Search'),
      (icon: Icons.movie_creation_outlined, label: 'Coming'),
      (icon: Icons.download_outlined, label: 'Downloads'),
      (icon: Icons.person_outline, label: 'Profile'),
    ];

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.only(top: 6, bottom: 4),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final selected = index == _navIndex;
            final color = selected ? Colors.white : const Color(0xFF6B6B6B);
            return GestureDetector(
              onTap: () => setState(() => _navIndex = index),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 64,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(items[index].icon, color: color, size: 24),
                    const SizedBox(height: 4),
                    Text(
                      items[index].label,
                      style: TextStyle(
                        color: color,
                        fontSize: 10,
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _MovieRowMetrics {
  final double sidePadding;
  final double gap;
  final double cardWidth;
  final double cardHeight;
  final double borderRadius;
  final double titleSize;
  final double watermarkSize;
  final double sectionTitleSize;
  final bool fillRow;

  const _MovieRowMetrics({
    required this.sidePadding,
    required this.gap,
    required this.cardWidth,
    required this.cardHeight,
    required this.borderRadius,
    required this.titleSize,
    required this.watermarkSize,
    required this.sectionTitleSize,
    required this.fillRow,
  });
}

class _MoviePosterCard extends StatelessWidget {
  final HomeItem item;
  final _MovieRowMetrics metrics;
  final VoidCallback onTap;
  final bool expand;

  const _MoviePosterCard({
    required this.item,
    required this.metrics,
    required this.onTap,
    this.expand = false,
  });

  @override
  Widget build(BuildContext context) {
    final card = DecoratedBox(
      decoration: BoxDecoration(
        color: item.color,
        borderRadius: BorderRadius.circular(metrics.borderRadius),
      ),
      child: Padding(
        padding: EdgeInsets.all(metrics.cardWidth * 0.08),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                item.title.toUpperCase(),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: metrics.titleSize,
                  letterSpacing: 0.3,
                  height: 1.1,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                'NOVAFLIX',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: metrics.watermarkSize,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return GestureDetector(
      onTap: onTap,
      child: expand
          ? AspectRatio(
              aspectRatio: 1 / 1.32,
              child: card,
            )
          : SizedBox(
              width: metrics.cardWidth,
              height: metrics.cardHeight,
              child: card,
            ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onPressed;

  const _HeroButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(4),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: foregroundColor, size: 20),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  color: foregroundColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
