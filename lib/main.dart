import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MedinowApp());

class MedinowApp extends StatelessWidget {
  const MedinowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UI Replicas',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'CustomFont',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF039EA2)),
      ),
      initialRoute: '/menu',
      routes: {
        '/menu': (_) => const ScreensMenu(),
        '/': (_) => const WelcomeMedinowScreen(),
        SecretsOfAtlantisScreen.route: (_) => const SecretsOfAtlantisScreen(),
        MeditateFeedScreen.route: (_) => const MeditateFeedScreen(),
        MeditateCatalogScreen.route: (_) => const MeditateCatalogScreen(),
        TasksDashboardScreen.route: (_) => const TasksDashboardScreen(),
        WelcomeMedinowScreen.route: (_) => const WelcomeMedinowScreen(),
      },
    );
  }
}

/// --------------------------------------------------------------
/// Меню экранов
/// --------------------------------------------------------------
class ScreensMenu extends StatelessWidget {
  const ScreensMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Welcome – medinow', WelcomeMedinowScreen.route),
      ('Secrets of Atlantis', SecretsOfAtlantisScreen.route),
      ('Meditate – Feed', MeditateFeedScreen.route),
      ('Meditate – Catalog', MeditateCatalogScreen.route),
      ('Tasks Dashboard', TasksDashboardScreen.route),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Demo Screens')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          return ListTile(
            tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              items[i].$1,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, items[i].$2),
          );
        },
      ),
    );
  }
}

/// --------------------------------------------------------------
/// 1) Podcast – Secrets of Atlantis
/// --------------------------------------------------------------
class SecretsOfAtlantisScreen extends StatelessWidget {
  static const route = '/podcast';
  const SecretsOfAtlantisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      body: SafeArea(
        child: Column(
          children: [
            // ======= ШАПКА =======
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: SizedBox(
                height: 300,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ClipPath(
                        clipper: const _CoverClipper(
                          radius: 36,
                          curveDepth: 150,
                        ),
                        child: Image.asset(
                          'assets/images/atlantis_cover.png',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                    ),
                    // Кнопки сверху
                    Positioned(
                      top: 14,
                      left: 14,
                      child: _CircleIconButton(
                        icon: Icons.arrow_back,
                        onTap: () => Navigator.pop(context),
                      ),
                    ),
                    Positioned(
                      top: 14,
                      right: 14,
                      child: _CircleIconButton(
                        icon: Icons.more_horiz,
                        onTap: () {},
                      ),
                    ),
                    // Большая Play
                    Align(
                      alignment: const Alignment(0, 0.88),
                      child: Container(
                        width: 104,
                        height: 104,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x1F000000),
                              blurRadius: 24,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Container(
                            width: 84,
                            height: 84,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF8A34),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                              size: 56,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ======= Контент =======
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    SizedBox(height: 12),
                    _TitleFollow(),
                    SizedBox(height: 16),
                    _HostInfoCard(),
                    SizedBox(height: 16),
                    _InviteCard(),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======= ClipPath для шапки =======
class _CoverClipper extends CustomClipper<Path> {
  final double radius;
  final double curveDepth;
  const _CoverClipper({this.radius = 24, this.curveDepth = 54});

  @override
  Path getClip(Size size) {
    final r = radius;
    final d = curveDepth;

    final path = Path();
    path.moveTo(0, r);
    path.quadraticBezierTo(0, 0, r, 0);
    path.lineTo(size.width - r, 0);
    path.quadraticBezierTo(size.width, 0, size.width, r);
    path.lineTo(size.width, size.height);
    path.quadraticBezierTo(size.width / 2, size.height - d, 0, size.height);
    path.lineTo(0, r);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant _CoverClipper oldClipper) =>
      oldClipper.radius != radius || oldClipper.curveDepth != curveDepth;
}

// ======= Круглая маленькая кнопка =======
class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleIconButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 1,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, size: 20, color: const Color(0xFF232323)),
        ),
      ),
    );
  }
}

// ======= Заголовок + Follow =======
class _TitleFollow extends StatelessWidget {
  const _TitleFollow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Secrets of Atlantis',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: const Color(0xFF232323),
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: SizedBox(
            height: 36,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFFF8A34), width: 1.5),
                foregroundColor: const Color(0xFFFF8A34),
                padding: const EdgeInsets.symmetric(horizontal: 22),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Follow',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ======= Фиолетовая карточка «о хосте» =======
class _HostInfoCard extends StatelessWidget {
  const _HostInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    const topBg = Color(0xFF44328E);
    const barBg = Color(0xFF1E164C);
    const pillBg = Color(0xFF2C245C);
    const white90 = Color(0xE6FFFFFF);
    const white70 = Color(0xB3FFFFFF);
    const orange = Color(0xFFFF8A34);

    return Container(
      decoration: BoxDecoration(
        color: topBg,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          // ---------- Верхняя часть ----------
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 14, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(
                    'https://i.pravatar.cc/100?img=5',
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            'Codin',
                            style: TextStyle(
                              color: white90,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              height: 1.0,
                            ),
                          ),
                          SizedBox(width: 10),
                          _Pill(text: 'Host', bg: pillBg),
                        ],
                      ),
                      const SizedBox(height: 10),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            color: white70,
                            fontSize: 16,
                            height: 1.35,
                          ),
                          children: [
                            TextSpan(
                              text:
                                  'The Secrets of Atlantis podcast is designed for all fantasy enthusiasts, everything from debunking underwat...',
                            ),
                            TextSpan(
                              text: '  see more',
                              style: TextStyle(
                                color: white90,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  splashRadius: 22,
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: white90,
                    size: 28,
                  ),
                ),
              ],
            ),
          ),

          // рейтинг + жанр
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: pillBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '4.8',
                        style: TextStyle(
                          color: white90,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.star_border_rounded, color: white90, size: 18),
                      SizedBox(width: 8),
                      Text('(10)', style: TextStyle(color: white70)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                const Text('·', style: TextStyle(color: white70, fontSize: 22)),
                const SizedBox(width: 12),
                const _Pill(text: 'Fantasy', bg: pillBg),
                const Spacer(),
              ],
            ),
          ),

          // ---------- Нижняя полоса ----------
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 18, 14),
            decoration: const BoxDecoration(
              color: barBg,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Row(
              children: [
                // Аватарки + "+10" как пятый круг
                SizedBox(
                  height: 46,
                  width: 226,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: const [
                      Positioned(
                        left: 0,
                        child: _AvatarRing(
                          url: 'https://i.pravatar.cc/100?img=11',
                        ),
                      ),
                      Positioned(
                        left: 36,
                        child: _AvatarRing(
                          url: 'https://i.pravatar.cc/100?img=12',
                        ),
                      ),
                      Positioned(
                        left: 72,
                        child: _AvatarRing(
                          url: 'https://i.pravatar.cc/100?img=13',
                        ),
                      ),
                      Positioned(
                        left: 108,
                        child: _AvatarRing(
                          url: 'https://i.pravatar.cc/100?img=14',
                        ),
                      ),
                      Positioned(left: 144, child: _CountRing(text: '+10')),
                    ],
                  ),
                ),
                const Spacer(),
                const Icon(Icons.podcasts, color: orange),
                const SizedBox(width: 8),
                const Text(
                  'Live',
                  style: TextStyle(
                    color: orange,
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Маленькая «таблетка»
class _Pill extends StatelessWidget {
  final String text;
  final Color bg;
  const _Pill({super.key, required this.text, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xE6FFFFFF),
          fontWeight: FontWeight.w800,
          fontSize: 14,
        ),
      ),
    );
  }
}

// Аватарка с тонкой чёрной окантовкой
class _AvatarRing extends StatelessWidget {
  final String url;
  const _AvatarRing({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      padding: const EdgeInsets.all(1.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black, width: 1.0),
      ),
      child: ClipOval(
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: const Color(0xFFE5E7EB),
            alignment: Alignment.center,
            child: const Icon(Icons.person, size: 22, color: Color(0xFF6B7280)),
          ),
        ),
      ),
    );
  }
}

// Круг-счётчик
class _CountRing extends StatelessWidget {
  final String text;
  const _CountRing({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      padding: const EdgeInsets.all(1.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black, width: 1.0),
      ),
      child: ClipOval(
        child: Container(
          color: const Color(0xFFFF8A34),
          alignment: Alignment.center,
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}

// ======= Маленькая чипка =======
class _Chip extends StatelessWidget {
  final IconData? icon;
  final String text;
  final bool light;
  const _Chip({super.key, this.icon, required this.text, this.light = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: light ? Colors.white : const Color(0xFF6C55D9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 14,
              color: light ? const Color(0xFF232323) : Colors.white,
            ),
            const SizedBox(width: 3),
          ],
          Text(
            text,
            style: TextStyle(
              color: light ? const Color(0xFF232323) : Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ======= Жёлтая карточка «Invite» =======
class _InviteCard extends StatelessWidget {
  const _InviteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 430),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Image.asset(
            'assets/images/invite_banner.png',
            height: 160,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
      ),
    );
  }
}

/// --------------------------------------------------------------
/// 2) Meditate – Feed (1:1)
/// --------------------------------------------------------------
class MeditateFeedScreen extends StatelessWidget {
  static const route = '/meditate-feed';
  const MeditateFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Meditate'), centerTitle: false),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _HeroCard(),
          SizedBox(height: 16),
          _PlayNextButton(),
          SizedBox(height: 20),
          _EpisodeTile(
            color: Color(0xFF3D8BFF),
            title: 'Sweet Memories',
            subtitle: 'December 29 Pre-Launch',
          ),
          Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
          _EpisodeTile(
            color: Color(0xFF10B981),
            title: 'A Day Dream',
            subtitle: 'December 29 Pre-Launch',
          ),
          Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
          _EpisodeTile(
            color: Color(0xFFF2994A),
            title: 'Mind Explore',
            subtitle: 'December 29 Pre-Launch',
          ),
        ],
      ),
    );
  }
}

/// Большая карточка (Meditate)
class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(
                  'assets/images/mind_deep_relax.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Peter Mach',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Mind Deep Relax',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happnies session across the World.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black.withOpacity(.7),
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Пилюля Play Next Session (кастом)
class _PlayNextButton extends StatelessWidget {
  const _PlayNextButton();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () {},
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFF039EA2), // акцент
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.play_arrow_rounded, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Play Next Session',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Элемент списка эпизодов
class _EpisodeTile extends StatelessWidget {
  final Color color;
  final String title;
  final String subtitle;

  const _EpisodeTile({
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.play_arrow_rounded, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'December 29 Pre-Launch',
                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: Color(0xFFBDBDBD)),
        ],
      ),
    );
  }
}

/// --------------------------------------------------------------
/// 3) Meditate – Catalog (assets + акцент; мини-картинки по центру и крупнее)
/// --------------------------------------------------------------
class MeditateCatalogScreen extends StatefulWidget {
  static const route = '/meditate-catalog';
  const MeditateCatalogScreen({super.key});

  @override
  State<MeditateCatalogScreen> createState() => _MeditateCatalogScreenState();
}

class _MeditateCatalogScreenState extends State<MeditateCatalogScreen> {
  final _categories = const [
    'All',
    'Bible in a Year',
    'Dailies',
    'Minutes',
    'Novice',
  ];
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: const Text('Meditate'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          // chips
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => _CategoryPill(
                text: _categories[i],
                selected: _selected == i,
                onTap: () => setState(() => _selected = i),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // HERO CARD (asset)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _FeatureCard(
              imageAsset: 'assets/images/feature_moon.png',
              title: 'A Song of Moon',
              subtitle: 'Start with the basics',
              metaIcon: Icons.favorite_border,
              metaText: '9 Sessions',
              onStart: () {},
            ),
          ),

          const SizedBox(height: 12),

          // GRID 2xN (assets)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _CoursesGrid(
              items: const [
                CourseItem(
                  imageAsset: 'assets/images/card_sleep_hour.png',
                  title: 'The Sleep Hour',
                  author: 'Ashna Mukherjee',
                  meta: '3 Sessions',
                  bgColor: Color.fromARGB(255, 240, 146, 53),
                ),
                CourseItem(
                  imageAsset: 'assets/images/card_sun_energy.png',
                  title: 'Sun and Energy',
                  author: 'Micheal Hiu',
                  meta: '5 minutes',
                  bgColor: Color(0xFFF1C84C),
                ),
                CourseItem(
                  imageAsset: 'assets/images/card_relax_with_me.png',
                  title: 'Relax with Me',
                  author: 'Amanda James',
                  meta: '3 Sessions',
                  bgColor: Color(0xFF2D83EE),
                ),
                CourseItem(
                  imageAsset: 'assets/images/card_easy_mission.png',
                  title: 'Easy on the Mission',
                  author: 'Peter Mach',
                  meta: '5 minutes',
                  bgColor: Color.fromARGB(255, 3, 158, 162),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Капсульные фильтры в стиле макета
class _CategoryPill extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryPill({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final selColor = const Color(0xFF039EA2); // акцент
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? selColor : Colors.white,
          border: Border.all(
            color: selected ? selColor : const Color(0xFFE5E7EB),
          ),
          borderRadius: BorderRadius.circular(999),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: selColor.withOpacity(.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF111827),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

/// Большая карточка курса (asset)
class _FeatureCard extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String subtitle;
  final IconData metaIcon;
  final String metaText;
  final VoidCallback onStart;

  const _FeatureCard({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.subtitle,
    required this.metaIcon,
    required this.metaText,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.asset(imageAsset, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                const SizedBox(width: 4),
                Icon(metaIcon, size: 18, color: const Color(0xFF6B7280)),
                const SizedBox(width: 6),
                Text(
                  metaText,
                  style: const TextStyle(color: Color(0xFF6B7280)),
                ),
                const Spacer(),
                TextButton(
                  onPressed: onStart,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Start',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.chevron_right, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Сетка карточек 2×N
class _CoursesGrid extends StatelessWidget {
  final List<CourseItem> items;
  const _CoursesGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 206, // ↑ больше места под крупную картинку
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (_, i) => _SmallCourseCard(item: items[i]),
    );
  }
}

class CourseItem {
  final String imageAsset;
  final String title;
  final String author;
  final String meta;
  final Color bgColor;
  const CourseItem({
    required this.imageAsset,
    required this.title,
    required this.author,
    required this.meta,
    this.bgColor = const Color(0xFFE5E7EB),
  });
}

/// Маленькая карточка курса — КАРТИНКА ПО ЦЕНТРУ И КРУПНЕЕ
class _SmallCourseCard extends StatelessWidget {
  final CourseItem item;
  const _SmallCourseCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ↑ мини-обложка: центр + крупнее
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 96, // было 72 — увеличили
                color: item.bgColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Image.asset(
                      item.imageAsset,
                      // Сохраняем прозрачности PNG, центрируем
                      alignment: Alignment.center,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              item.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  item.meta,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Start',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      SizedBox(width: 2),
                      Icon(Icons.chevron_right, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// --------------------------------------------------------------
/// 4) Welcome – medinow
/// --------------------------------------------------------------
class WelcomeMedinowScreen extends StatelessWidget {
  static const route = '/welcome';
  const WelcomeMedinowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF039EA2),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'medinow',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Meditate With Us!',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          height: 60,
                          child: _whitePillButton(
                            text: 'Sign in with Apple',
                            icon: Icons.apple,
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 60,
                          child: _whitePillButton(
                            text: 'Continue with Email or Phone',
                            icon: Icons.email_outlined,
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(height: 12),
                        Center(
                          child: TextButton(
                            onPressed: () => _openLink(
                              Uri.parse('https://accounts.google.com/'),
                            ),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              textStyle: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            child: const Text(
                              'Continue with Google',
                              style: TextStyle(
                                fontFamily: 'PlusJakartaSans',
                                fontStyle: FontStyle.normal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        Image.asset(
                          'assets/images/meditate.png',
                          fit: BoxFit.contain,
                          width: MediaQuery.of(context).size.width * 0.78,
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget _whitePillButton({
  required String text,
  required IconData icon,
  required VoidCallback onPressed,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF1E1E1E),
      elevation: 0,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      shape: const StadiumBorder(),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}

Future<void> _openLink(Uri url) async {
  final ok = await launchUrl(url, mode: LaunchMode.externalApplication);
  if (!ok) throw 'Could not launch $url';
}

/// --------------------------------------------------------------
/// 5) Tasks Dashboard — ручное назначение аватарок по путям
/// --------------------------------------------------------------
class TasksDashboardScreen extends StatefulWidget {
  static const route = '/tasks';
  const TasksDashboardScreen({super.key});

  @override
  State<TasksDashboardScreen> createState() => _TasksDashboardScreenState();
}

class _TasksDashboardScreenState extends State<TasksDashboardScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF5F6FA);

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          children: [
            const _HeaderBar(), // аватар #1
            const SizedBox(height: 18),

            // ------- Weekly -------
            const _SectionTitle(
              title: 'My Weekly Tasks',
              subtitle: '18 Tasks Pending',
              actions: [
                _SquareIcon(Icons.tune, onTap: _noop),
                SizedBox(width: 10),
                _SquareIcon(Icons.add, onTap: _noop),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: _MiniTaskCardManual(
                    title: 'Create a\nLanding Page',
                    chips: [
                      _ChipData(
                        'UI/UX Design',
                        Color(0xFFF1EDFF),
                        Color(0xFF7D6FE6),
                      ),
                      _ChipData('High', Color(0xFFFFE8EF), Color(0xFFE65D86)),
                    ],
                    date: 'Mon, 12 July 2022',
                    // ручной набор: 2,3,4
                    avatarPaths: [
                      '$kAvatarDir/2.png',
                      '$kAvatarDir/3.png',
                      '$kAvatarDir/4.png',
                    ],
                    extraText: '3+',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _MiniTaskCardManual(
                    title: 'Develop a\nWebsite',
                    chips: [
                      _ChipData(
                        'Development',
                        Color(0xFFEFF6FF),
                        Color(0xFF2F7AD9),
                      ),
                      _ChipData('Low', Color(0xFFEFFFF3), Color(0xFF3DBE68)),
                    ],
                    date: 'Mon, 30 July 2022',
                    // ручной набор: 5,6
                    avatarPaths: ['$kAvatarDir/5.png', '$kAvatarDir/6.png'],
                    extraText: '2+',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),

            // ------- Today -------
            const _SectionTitle(
              title: "Today’s Tasks",
              subtitle: '18 Tasks Pending',
              actions: [
                _SquareIcon(Icons.tune, onTap: _noop),
                SizedBox(width: 10),
                _SquareIcon(Icons.add, onTap: _noop),
              ],
            ),
            const SizedBox(height: 12),
            const _TodayTaskCardManual(
              title: 'Design 2 App Screens',
              project: 'Crypto Wallet App',
              date: 'Mon, 10 July 2022',
              completed: true,
              // ручной набор: 7,3
              avatarPaths: ['$kAvatarDir/7.png', '$kAvatarDir/3.png'],
              extraText: '1+',
            ),
            const SizedBox(height: 10),
            const _TodayTaskCardManual(
              title: 'Design Homepage',
              project: 'Water Company Website',
              date: 'Mon, 10 July 2022',
              completed: false,
              // ручной набор: 5,1
              avatarPaths: ['$kAvatarDir/5.png', '$kAvatarDir/1.png'],
              extraText: '1+',
            ),
          ],
        ),
      ),

      bottomNavigationBar: _BottomBar(
        index: _tab,
        onChanged: (i) => setState(() => _tab = i),
        items: const [
          _BottomItem(Icons.home_outlined, 'Home'),
          _BottomItem(Icons.work_outline, 'Projects'),
          _BottomItem(Icons.calendar_today_outlined, 'Calendar'),
          _BottomItem(Icons.chat_bubble_outline, 'Messages'),
          _BottomItem(Icons.person_outline, 'Members'),
        ],
      ),
    );
  }
}

void _noop() {}

/// Путь к аватаркам (как в pubspec.yaml)
const String kAvatarDir = 'assets/images/people_tasks';

/// ===== Header (аватар #1 вручную) =====
class _HeaderBar extends StatelessWidget {
  const _HeaderBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipOval(child: _img('$kAvatarDir/1.png', w: 44, h: 44)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good Evening!',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF9CA3AF),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Dan Smith',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
              ),
            ],
          ),
        ),
        const _RoundIcon(Icons.search, onTap: _noop),
        const SizedBox(width: 10),
        const _RoundIcon(Icons.notifications_none_rounded, onTap: _noop),
      ],
    );
  }
}

/// ===== Заголовок секции =====
class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Widget>? actions;
  const _SectionTitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
            if (actions != null) ...actions!,
          ],
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF9CA3AF),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

/// ===== Карточка Weekly (аватары вручную без циклов) =====
class _MiniTaskCardManual extends StatelessWidget {
  final String title;
  final List<_ChipData> chips;
  final String date;
  final List<String> avatarPaths; // абсолютные пути (png/jpg)
  final String extraText;

  const _MiniTaskCardManual({
    super.key,
    required this.title,
    required this.chips,
    required this.date,
    required this.avatarPaths,
    required this.extraText,
  });

  @override
  Widget build(BuildContext context) {
    const double size = 34;
    const double step = 26;

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _TagChip(data: chips[0]),
                const SizedBox(width: 6),
                _TagChip(data: chips[1]),
                const Spacer(),
                const Icon(Icons.more_horiz, color: Color(0xFFBDBDBD)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                _OutlinedCircle(child: Icon(Icons.calendar_month, size: 14)),
                SizedBox(width: 8),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 34, top: 0),
              child: Text(
                date,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // ---- Аватарки вручную (0..2) ----
            SizedBox(
              width: step * (avatarPaths.length + 1),
              height: size,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  if (avatarPaths.length >= 1)
                    Positioned(
                      left: 0 * step,
                      child: _avatarCircle(avatarPaths[0], size),
                    ),
                  if (avatarPaths.length >= 2)
                    Positioned(
                      left: 1 * step,
                      child: _avatarCircle(avatarPaths[1], size),
                    ),
                  if (avatarPaths.length >= 3)
                    Positioned(
                      left: 2 * step,
                      child: _avatarCircle(avatarPaths[2], size),
                    ),
                  // bubble
                  Positioned(
                    left: avatarPaths.length * step,
                    child: _bubble(extraText, size),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ===== Карточка Today (аватары вручную без циклов) =====
class _TodayTaskCardManual extends StatelessWidget {
  final String title;
  final String project;
  final String date;
  final bool completed;
  final List<String> avatarPaths;
  final String extraText;

  const _TodayTaskCardManual({
    super.key,
    required this.title,
    required this.project,
    required this.date,
    required this.completed,
    required this.avatarPaths,
    required this.extraText,
  });

  @override
  Widget build(BuildContext context) {
    const double size = 34;
    const double step = 26;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: completed
                          ? const Color(0xFF6B7280)
                          : const Color(0xFF111827),
                      decoration: completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationThickness: 2,
                    ),
                  ),
                ),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: completed
                        ? const Color(0xFF3D8BFF)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: completed
                          ? const Color(0xFF3D8BFF)
                          : const Color(0xFFE5E7EB),
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    completed ? Icons.check : Icons.circle_outlined,
                    size: completed ? 16 : 0,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              project,
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            const Divider(height: 1, thickness: 1, color: Color(0xFFEDEDED)),
            const SizedBox(height: 12),
            Row(
              children: [
                const _OutlinedCircle(
                  child: Icon(Icons.calendar_month, size: 14),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(date)),
                // ---- Аватарки вручную (макс 2) ----
                SizedBox(
                  width: step * (avatarPaths.length + 1),
                  height: size,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      if (avatarPaths.length >= 1)
                        Positioned(
                          left: 0 * step,
                          child: _avatarCircle(avatarPaths[0], size),
                        ),
                      if (avatarPaths.length >= 2)
                        Positioned(
                          left: 1 * step,
                          child: _avatarCircle(avatarPaths[1], size),
                        ),
                      Positioned(
                        left: avatarPaths.length * step,
                        child: _bubble(extraText, size),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ===== Набор маленьких утилит =====
Widget _img(String path, {double? w, double? h}) {
  // png → fallback на jpg, если нужно
  return Image.asset(
    path,
    width: w,
    height: h,
    fit: BoxFit.cover,
    errorBuilder: (_, __, ___) => Image.asset(
      path.replaceAll('.png', '.jpg'),
      width: w,
      height: h,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        width: w,
        height: h,
        color: const Color(0xFFE5E7EB),
        alignment: Alignment.center,
        child: const Icon(Icons.person, color: Color(0xFF6B7280)),
      ),
    ),
  );
}

Widget _avatarCircle(String path, double size) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 2),
      boxShadow: const [
        BoxShadow(
          color: Color(0x11000000),
          blurRadius: 6,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: ClipOval(child: _img(path)),
  );
}

Widget _bubble(String text, double size) {
  return Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFFFFB54A),
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 2),
      boxShadow: const [
        BoxShadow(
          color: Color(0x11000000),
          blurRadius: 6,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w800,
        fontSize: 13,
      ),
    ),
  );
}

/// ===== Остальные элементы (без изменений) =====
class _BottomBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  final List<_BottomItem> items;

  const _BottomBar({
    super.key,
    required this.index,
    required this.onChanged,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onChanged(i),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: index == i
                            ? const Color(0xFFF1F5F9)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          Icon(items[i].icon),
                          const SizedBox(height: 2),
                          Text(
                            items[i].label,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: index == i
                                  ? const Color(0xFF111827)
                                  : const Color(0xFF9CA3AF),
                            ),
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
    );
  }
}

class _BottomItem {
  final IconData icon;
  final String label;
  const _BottomItem(this.icon, this.label);
}

class _RoundIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIcon(this.icon, {required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, size: 20, color: const Color(0xFF111827)),
        ),
      ),
    );
  }
}

class _SquareIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SquareIcon(this.icon, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Icon(icon, size: 20, color: const Color(0xFF111827)),
      ),
    );
  }
}

class _OutlinedCircle extends StatelessWidget {
  final Widget child;
  const _OutlinedCircle({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Center(child: child),
    );
  }
}

class _TagChip extends StatelessWidget {
  final _ChipData data;
  const _TagChip({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: data.bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        data.text,
        style: TextStyle(
          color: data.fg,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _ChipData {
  final String text;
  final Color bg;
  final Color fg;
  const _ChipData(this.text, this.bg, this.fg);
}
