import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'city.dart';
import 'app_theme.dart';
import 'profile_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const CitiesApp());
}

class CitiesApp extends StatelessWidget {
  const CitiesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Favourite Cities',
      theme: AppTheme.dark,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Header
          SliverToBoxAdapter(child: _AppHeader()),

          // Grid 2 column
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    _AnimatedCityCard(city: City.samples[index], index: index),
                childCount: City.samples.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 column
                crossAxisSpacing: 10, // jarak kiri-kanan
                mainAxisSpacing: 10, // jarak atas-bawah
                childAspectRatio: 0.85, // lebih pendek
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}

class _AppHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 24,
        right: 24,
        bottom: 24,
      ),
      decoration: AppDecorations.headerGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: AppDecorations.accentIconBox(colors.accent),
                child: Icon(
                  Icons.explore_rounded,
                  color: colors.accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text('WANDERLIST', style: AppTextStyles.brandLabel),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                ),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.12)),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text('My Favourite\nCities', style: AppTextStyles.heroTitle),
          const SizedBox(height: 8),
          Text(
            '${City.samples.length} destinations saved',
            style: AppTextStyles.heroSubtitle.copyWith(color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _AnimatedCityCard extends StatefulWidget {
  final City city;
  final int index;

  const _AnimatedCityCard({required this.city, required this.index});

  @override
  State<_AnimatedCityCard> createState() => _AnimatedCityCardState();
}

class _AnimatedCityCardState extends State<_AnimatedCityCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: 100 * widget.index), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: _CityCard(city: widget.city),
      ),
    );
  }
}

class _CityCard extends StatefulWidget {
  final City city;
  const _CityCard({required this.city});

  @override
  State<_CityCard> createState() => _CityCardState();
}

class _CityCardState extends State<_CityCard> {
  bool _pressed = false;

  Color get accent => Color(int.parse(widget.city.accentHex));

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        child: Container(
          decoration: AppDecorations.cityCard(accent),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: _CardImage(city: widget.city, accent: accent),
                ),

                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Nama bandar
                        Text(
                          widget.city.name,
                          style: AppTextStyles.cityName.copyWith(fontSize: 26),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 2),

                        Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              color: accent,
                              size: 12,
                            ),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                widget.city.country,
                                style: AppTextStyles.countryLabel.copyWith(
                                  color: accent,
                                  fontSize: 18,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Container(
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                accent.withOpacity(0.4),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          widget.city.description,
                          style: AppTextStyles.description.copyWith(
                            fontSize: 15,
                            color: colors.textSecondary.withOpacity(0.55),
                            height: 1.4,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        // Bintang + rating
                        _StarRow(rating: widget.city.rating, accent: accent),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardImage extends StatelessWidget {
  final City city;
  final Color accent;

  const _CardImage({required this.city, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image(
          image: AssetImage(city.imageUrl),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            decoration: AppDecorations.imagePlaceholder(accent),
            child: Center(
              child: Icon(
                Icons.location_city_rounded,
                color: accent.withOpacity(0.5),
                size: 36,
              ),
            ),
          ),
        ),

        Positioned.fill(
          child: DecoratedBox(decoration: AppDecorations.imageBottomFade),
        ),

        Positioned(
          top: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: AppDecorations.imageOverlayBadge,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star_rounded, color: accent, size: 11),
                const SizedBox(width: 3),
                Text(
                  city.rating.toString(),
                  style: AppTextStyles.imageRating.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StarRow extends StatelessWidget {
  final double rating;
  final Color accent;

  const _StarRow({required this.rating, required this.accent});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    int full = rating.floor();

    return Row(
      children: [
        for (int i = 0; i < 5; i++)
          Icon(
            i < full ? Icons.star_rounded : Icons.star_outline_rounded,
            color: i < full ? accent : Colors.white.withOpacity(0.2),
            size: 18,
          ),
        const SizedBox(width: 5),
        Text(
          rating.toString(),
          style: AppTextStyles.ratingValue.copyWith(
            color: colors.textMuted,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
