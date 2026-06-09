import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const PortfolioApp());
}

// ─────────────────────────────────────────────
// APP
// ─────────────────────────────────────────────

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mujahid Jadoon – Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}

// ─────────────────────────────────────────────
// SCROLL KEYS — used by nav to jump to sections
// ─────────────────────────────────────────────

final _aboutKey      = GlobalKey();
final _techKey       = GlobalKey();
final _projectsKey   = GlobalKey();
final _experienceKey = GlobalKey();
final _communityKey  = GlobalKey();
final _contactKey    = GlobalKey();

void _scrollTo(GlobalKey key) {
  final ctx = key.currentContext;
  if (ctx != null) {
    Scrollable.ensureVisible(ctx,
        duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
  }
}

// ─────────────────────────────────────────────
// PAGE
// ─────────────────────────────────────────────

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final contentWidth = width > 1100 ? 1000.0 : width * 0.92;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: contentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _TopNav(),
                const SizedBox(height: 32),
                const _HeroSection(),
                const SizedBox(height: 48),
                _AnchorSection(key: _aboutKey,      child: const _AboutSection()),
                const SizedBox(height: 48),
                _AnchorSection(key: _techKey,       child: const _TechSection()),
                const SizedBox(height: 48),
                _AnchorSection(key: _projectsKey,   child: const _ProjectsSection()),
                const SizedBox(height: 48),
                _AnchorSection(key: _experienceKey, child: const _ExperienceSection()),
                const SizedBox(height: 48),
                _AnchorSection(key: _communityKey,  child: const _CommunitySection()),
                const SizedBox(height: 48),
                _AnchorSection(key: _contactKey,    child: const _ContactSection()),
                const SizedBox(height: 32),
                const _Footer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Thin wrapper that gives each section a GlobalKey anchor without touching the
/// section widget itself.
class _AnchorSection extends StatelessWidget {
  final Widget child;
  const _AnchorSection({super.key, required this.child});

  @override
  Widget build(BuildContext context) => child;
}

// ─────────────────────────────────────────────
// TOP NAV  (mirrors < Hamza /> nav)
// ─────────────────────────────────────────────

class _TopNav extends StatelessWidget {
  const _TopNav();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 720;

    final brand = GestureDetector(
      onTap: () => _scrollTo(_aboutKey),
      child: RichText(
        text: const TextSpan(
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          children: [
            TextSpan(text: '< ', style: TextStyle(color: Color(0xFF6366F1))),
            TextSpan(text: 'Mujahid'),
            TextSpan(text: ' />', style: TextStyle(color: Color(0xFF6366F1))),
          ],
        ),
      ),
    );

    final links = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _NavLink('About',      () => _scrollTo(_aboutKey)),
        _NavLink('Tech',       () => _scrollTo(_techKey)),
        _NavLink('Projects',   () => _scrollTo(_projectsKey)),
        _NavLink('Experience', () => _scrollTo(_experienceKey)),
        _NavLink('Community',  () => _scrollTo(_communityKey)),
      ],
    );

    final cta = OutlinedButton(
      onPressed: () => _scrollTo(_contactKey),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFF6366F1)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
      child: const Text(
        "LET'S CHAT!",
        style: TextStyle(fontSize: 12, letterSpacing: 1.2, color: Color(0xFF6366F1)),
      ),
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D).withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.shade800),
      ),
      child: isWide
          ? Row(
        children: [
          brand,
          const Spacer(),
          links,
          const SizedBox(width: 20),
          cta,
        ],
      )
          : Row(
        children: [
          brand,
          const Spacer(),
          cta,
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _NavLink(this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          color: Colors.blueGrey.shade300,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HERO
// ─────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    final badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.blueGrey.shade600),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7, height: 7,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF4ADE80),
            ),
          ),
          const SizedBox(width: 8),
          Text('Open to opportunities',
              style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade200)),
        ],
      ),
    );

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello! I\'m Mujahid',
          style: TextStyle(
            fontSize: isWide ? 38 : 28,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF22D3EE), Color(0xFF6366F1), Color(0xFFA855F7)],
          ).createShader(bounds),
          child: Text(
            'A Flutter Developer with a\nsecurity-first mindset',
            style: TextStyle(
              fontSize: isWide ? 28 : 20,
              fontWeight: FontWeight.w600,
              height: 1.3,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );

    final quote = Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: const Color(0xFF6366F1), width: 3)),
        color: Colors.blueGrey.shade900.withOpacity(0.3),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
      ),
      child: Text(
        '"Build secure, build clean, build things that matter."',
        style: TextStyle(
          fontSize: 13,
          fontStyle: FontStyle.italic,
          color: Colors.blueGrey.shade200,
          height: 1.6,
        ),
      ),
    );

    final body = Text(
      'Software engineering graduate with hands-on experience in production Flutter apps, '
          'clean architecture, and cybersecurity. I build mobile applications that are fast, '
          'secure, and easy to maintain.',
      style: TextStyle(
        fontSize: 14,
        color: Colors.blueGrey.shade300,
        height: 1.7,
      ),
    );

    final actions = Wrap(
      spacing: 12,
      runSpacing: 10,
      children: [
        ElevatedButton(
          onPressed: () => _scrollTo(_projectsKey),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6366F1),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Text('View Projects'),
        ),
        OutlinedButton(
          onPressed: () => _scrollTo(_contactKey),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Colors.blueGrey.shade500),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Text('Contact Me'),
        ),
      ],
    );

    final meta = Wrap(
      spacing: 20,
      runSpacing: 8,
      children: const [
        _MetaChip(icon: Icons.location_on_outlined, text: 'Abbottabad, Pakistan'),
        _MetaChip(icon: Icons.work_outline, text: '2+ years experience'),
        _MetaChip(icon: Icons.school_outlined, text: 'AUST – SE Graduate 2025'),
      ],
    );

    final profilePic = SizedBox(
      width: 280,
      child: Image.asset(
        'assets/profile.png',
        fit: BoxFit.contain,
      ),
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        badge,
        const SizedBox(height: 18),
        heading,
        quote,
        const SizedBox(height: 16),
        body,
        const SizedBox(height: 20),
        actions,
        const SizedBox(height: 20),
        meta,
      ],
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: content),
          const SizedBox(width: 40),
          profilePic,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: profilePic),
        const SizedBox(height: 24),
        content,
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _MetaChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.blueGrey.shade400),
        const SizedBox(width: 5),
        Text(text, style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade300)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// SHARED SECTION SHELL
// ─────────────────────────────────────────────

class _SectionShell extends StatelessWidget {
  final String tag;        // small label above title
  final String title;
  final String subtitle;
  final Widget child;

  const _SectionShell({
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tag.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            letterSpacing: 2,
            color: Color(0xFF6366F1),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(fontSize: 13, color: Colors.blueGrey.shade400),
        ),
        const SizedBox(height: 24),
        child,
      ],
    );
  }
}

// ─────────────────────────────────────────────
// ABOUT  (Hamza-style storytelling paragraphs)
// ─────────────────────────────────────────────

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      tag: 'Who I am',
      title: 'About Me',
      subtitle: 'Flutter developer with a cybersecurity background.',
      child: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;

        const p1 = _AboutPara(
          text:
          'I\'m a Flutter developer and software engineering graduate who builds '
              'production-ready mobile applications. My work focuses on performance, '
              'scalability, and secure operations — combining clean architecture and '
              'solid state management with modern UI/UX principles.',
        );

        const p2 = _AboutPara(
          text:
          'Alongside mobile development, I have hands-on experience in cybersecurity — '
              'vulnerability assessment, incident response, and secure automation using Linux and SQL. '
              'I hold multiple professional certifications including the Google Cybersecurity Certificate. '
              'I\'m actively building real-world Flutter projects: secure input tools, e-commerce apps, '
              'and admin dashboards.',
        );

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Expanded(child: p1),
              SizedBox(width: 24),
              Expanded(child: p2),
            ],
          );
        }
        return const Column(
          children: [p1, SizedBox(height: 16), p2],
        );
      }),
    );
  }
}

class _AboutPara extends StatelessWidget {
  final String text;
  const _AboutPara({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: 14, color: Colors.blueGrey.shade300, height: 1.75),
    );
  }
}

// ─────────────────────────────────────────────
// TECH STACK  (grouped like Hamza's site)
// ─────────────────────────────────────────────

class _TechSection extends StatelessWidget {
  const _TechSection();

  static const _groups = [
    _TechGroup('Mobile Development',     ['Flutter', 'Dart', 'Material Design', 'Fluid Animations', 'Responsive Layouts']),
    _TechGroup('Backend & Data',          ['REST APIs', 'Firebase', 'SQLite', 'Encrypted Local Storage', 'WorkManager']),
    _TechGroup('Native & Platforms',     ['Android (Java/Kotlin)', 'Native IME', 'Background Services', 'CI/CD']),
    _TechGroup('Security & Tools',       ['Linux', 'SQL', 'Git', 'GitHub', 'Vulnerability Assessment', 'Automation']),
  ];

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      tag: 'What I use',
      title: 'Tech Stack',
      subtitle: 'Technologies I work with regularly.',
      child: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 650;
        final widgets = _groups
            .map((g) => _TechGroupCard(group: g))
            .toList();

        if (isWide) {
          return Column(children: [
            Row(children: [Expanded(child: widgets[0]), const SizedBox(width: 12), Expanded(child: widgets[1])]),
            const SizedBox(height: 12),
            Row(children: [Expanded(child: widgets[2]), const SizedBox(width: 12), Expanded(child: widgets[3])]),
          ]);
        }
        return Column(
          children: widgets.map((w) => Padding(padding: const EdgeInsets.only(bottom: 10), child: w)).toList(),
        );
      }),
    );
  }
}

class _TechGroup {
  final String title;
  final List<String> items;
  const _TechGroup(this.title, this.items);
}

class _TechGroupCard extends StatelessWidget {
  final _TechGroup group;
  const _TechGroupCard({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            group.title,
            style: const TextStyle(
              fontSize: 11,
              letterSpacing: 1.3,
              color: Color(0xFF6366F1),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6, runSpacing: 6,
            children: group.items.map((item) => _TechChip(item)).toList(),
          ),
        ],
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;
  const _TechChip(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0D0D0D),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.blueGrey.shade700),
      ),
      child: Text(label, style: TextStyle(fontSize: 11, color: Colors.blueGrey.shade200)),
    );
  }
}

// ─────────────────────────────────────────────
// PROJECTS
// ─────────────────────────────────────────────

class _ProjectsSection extends StatelessWidget {
  const _ProjectsSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      tag: 'What I\'ve built',
      title: 'Projects',
      subtitle: 'Stuff I loved working on.',
      child: Column(
        children: [
          LayoutBuilder(builder: (context, constraints) {
            final isWide = constraints.maxWidth > 900;
            final cards = [
              const _ProjectCard(
                title: 'KeyInsight – Secure Input Monitoring Tool',
                featured: true,
                description:
                'Non-root Android app capturing system-wide keystrokes with Firebase Authentication, encrypted SQLite storage, and automated PDF report delivery via SMTP.',
                bullets: [
                  'Built with Flutter + Native Android IME — captures 100% of system keystrokes without root.',
                  'Architected encrypted SQLite (sqflite) storage with full CRUD and zero data loss offline.',
                  'Background scheduler auto-generates PDF reports and emails them on daily or weekly cycles.',
                ],
                videoAsset: 'assets/keyinsight.mp4',
                label: 'KeyInsight demo',
              ),
              const _ProjectCard(
                title: 'Delivery Wallae – Food Ordering App',
                description:
                'Cross-platform Flutter food ordering app with real-time order tracking and a clean, lime-accented UI.',
                bullets: [
                  'Categorized menu system (Burgers, Pizza, Coffee) with automated multi-item price calculations.',
                  'State-managed cart with quantity customization and a dedicated active orders dashboard.',
                ],
                videoAsset: 'assets/6.mp4',
                label: 'Delivery Wallae demo',
              ),
              const _ProjectCard(
                title: 'Tribu Perfumes – E‑Commerce Storefront',
                description:
                'Flutter storefront for an online perfume brand with smooth multi-page product flows and fluid navigation.',
                bullets: [
                  'Responsive, visually polished UI built with Material Design principles.',
                ],
                videoAsset: 'assets/5.mp4',
                label: 'Tribu Perfumes demo',
              ),
              const _ProjectCard(
                title: 'Cesta Trips & Admin Dashboards',
                description:
                'Travel booking prototypes and financial dashboards with data-driven interfaces and admin workflows.',
                bullets: [
                  'Built travel booking prototypes with location-based filtering and stay-spot discovery.',
                  'Developed financial dashboards with real-time sales charts and transaction history.',
                ],
                videoAsset: 'assets/3.mp4',
                label: 'Cesta Trips demo',
              ),
            ];

            if (isWide) {
              return Column(children: [
                IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Expanded(child: cards[0]),
                    const SizedBox(width: 12),
                    Expanded(child: cards[1]),
                  ]),
                ),
                const SizedBox(height: 12),
                IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Expanded(child: cards[2]),
                    const SizedBox(width: 12),
                    Expanded(child: cards[3]),
                  ]),
                ),
              ]);
            }

            return Column(
              children: cards
                  .map((c) => Padding(padding: const EdgeInsets.only(bottom: 12), child: c))
                  .toList(),
            );
          }),
          const SizedBox(height: 20),
          Center(
            child: OutlinedButton.icon(
              onPressed: () {}, // link to github
              icon: const Icon(Icons.open_in_new, size: 15),
              label: const Text('See More on GitHub'),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.blueGrey.shade600),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final List<String> bullets;
  final bool featured;
  final String videoAsset;
  final String label;

  const _ProjectCard({
    required this.title,
    required this.description,
    required this.bullets,
    required this.videoAsset,
    required this.label,
    this.featured = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blueGrey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          _ProjectVideo(assetPath: videoAsset, label: label),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              ),
              if (featured)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.green.shade400),
                    color: Colors.green.withOpacity(0.07),
                  ),
                  child: const Text('FEATURED',
                      style: TextStyle(fontSize: 9, letterSpacing: 1.3)),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(description,
              style: TextStyle(
                  fontSize: 12, color: Colors.blueGrey.shade300, height: 1.6)),
          const SizedBox(height: 8),
          ...bullets.map(
                (b) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontSize: 12, color: Color(0xFF6366F1))),
                  Expanded(
                    child: Text(b,
                        style: TextStyle(
                            fontSize: 12,
                            color: Colors.blueGrey.shade300,
                            height: 1.5)),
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

class _ProjectVideo extends StatefulWidget {
  final String assetPath;
  final String label;
  const _ProjectVideo({required this.assetPath, required this.label});

  @override
  State<_ProjectVideo> createState() => _ProjectVideoState();
}

class _ProjectVideoState extends State<_ProjectVideo> {
  late VideoPlayerController _controller;
  bool _initialized = false;
  bool _playing = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) {
        if (mounted) setState(() => _initialized = true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_initialized) return;
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _playing = false;
      } else {
        _controller.play();
        _playing = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: _initialized ? _controller.value.aspectRatio : 16 / 9,
      child: InkWell(
        onTap: _toggle,
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: _initialized
                  ? VideoPlayer(_controller)
                  : Container(color: const Color(0xFF141414)),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blueGrey.shade800),
                color: Colors.black.withOpacity(0.15),
              ),
            ),
            Center(
              child: Icon(
                _playing
                    ? Icons.pause_circle_filled_rounded
                    : Icons.play_circle_fill_rounded,
                size: 44,
                color: Colors.white.withOpacity(0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// EXPERIENCE
// ─────────────────────────────────────────────

class _ExperienceSection extends StatelessWidget {
  const _ExperienceSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      tag: 'Where I\'ve worked',
      title: 'Experience',
      subtitle: 'Reflection of what I\'ve been doing so far.',
      child: const Column(
        children: [
          _TimelineItem(
            title: 'Flutter Developer – Cohort Member',
            subtitle: 'URRAAN · Abbottabad · Aug 2024 – Nov 2024',
            bullets: [
              'Implemented clean architecture and state management (Provider/Bloc), improving code maintainability and team collaboration over 4 months.',
              'Led development of hybrid mobile solutions applying Material Design principles, contributing to a 10% increase in user engagement.',
              'Built responsive, user-friendly UI/UX using Flutter best practices within an agile team environment.',
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> bullets;

  const _TimelineItem({
    required this.title,
    required this.subtitle,
    required this.bullets,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 12, height: 12,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF22D3EE), Color(0xFF6366F1)],
                ),
              ),
            ),
            Container(width: 2, height: 80, color: Colors.blueGrey.shade800),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 3),
                Text(subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade400)),
                const SizedBox(height: 8),
                ...bullets.map(
                      (b) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ',
                            style: TextStyle(fontSize: 12, color: Color(0xFF6366F1))),
                        Expanded(
                          child: Text(b,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.blueGrey.shade300,
                                  height: 1.6)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// COMMUNITY  (mirrors Hamza's community section)
// ─────────────────────────────────────────────

class _CommunitySection extends StatelessWidget {
  const _CommunitySection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      tag: 'Giving back',
      title: 'Community Work',
      subtitle: '"If you want to go fast, go alone. If you want to go far, go together."',
      child: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;

        final items = [
          _CommunityCard(
            title: 'Event Manager',
            org: 'Metrix Pakistan · Aug 2022 – Oct 2022',
            description:
            'Managed the Metrix Conference at Pine Hill College, Abbottabad — coordinating speakers, logistics and attendee experience.',
          ),
        ];

        final stats = Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            _StatChip(value: '1', label: 'Conference\nManaged'),
            _StatChip(value: 'PKH', label: 'Community\nPresence'),
            _StatChip(value: '∞', label: 'Lessons\nLearned'),
          ],
        );

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: items
                      .map((i) => Padding(
                      padding: const EdgeInsets.only(bottom: 10), child: i))
                      .toList(),
                ),
              ),
              const SizedBox(width: 24),
              SizedBox(
                width: 220,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141414),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blueGrey.shade800),
                  ),
                  child: stats,
                ),
              ),
            ],
          );
        }

        return Column(children: [
          ...items.map((i) =>
              Padding(padding: const EdgeInsets.only(bottom: 10), child: i)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF141414),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blueGrey.shade800),
            ),
            child: stats,
          ),
        ]);
      }),
    );
  }
}

class _CommunityCard extends StatelessWidget {
  final String title;
  final String org;
  final String description;
  const _CommunityCard(
      {super.key,
        required this.title,
        required this.org,
        required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 3),
          Text(org,
              style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade400)),
          const SizedBox(height: 8),
          Text(description,
              style: TextStyle(
                  fontSize: 12, color: Colors.blueGrey.shade300, height: 1.6)),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String value;
  final String label;
  const _StatChip({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6366F1))),
        const SizedBox(height: 4),
        Text(label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: Colors.blueGrey.shade400)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// CONTACT
// ─────────────────────────────────────────────

class _ContactSection extends StatelessWidget {
  const _ContactSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      tag: 'Get in touch',
      title: "Let's build something together",
      subtitle: 'Open to opportunities, collaborations, and good conversations.',
      child: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;

        final links = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _ContactRow(icon: Icons.email_outlined,    label: 'Email',    value: 'mujahidnawazjadoon@gmail.com'),
            _ContactRow(icon: Icons.link,               label: 'LinkedIn', value: 'linkedin.com/in/mujahidnawazjadoon'),
            _ContactRow(icon: Icons.code,               label: 'GitHub',   value: 'github.com/jaidee12'),
            _ContactRow(icon: Icons.language,           label: 'Portfolio', value: 'jaidee12.github.io/portfolio'),
          ],
        );

        final cta = Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF141414),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Currently open to:',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ...['Full-time Flutter roles', 'Freelance projects', 'Open source collaboration']
                  .map((t) => Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_outline,
                        size: 14, color: Color(0xFF4ADE80)),
                    const SizedBox(width: 6),
                    Text(t,
                        style: TextStyle(
                            fontSize: 12, color: Colors.blueGrey.shade300)),
                  ],
                ),
              )),
            ],
          ),
        );

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: links),
              const SizedBox(width: 24),
              SizedBox(width: 260, child: cta),
            ],
          );
        }

        return Column(children: [
          links,
          const SizedBox(height: 16),
          cta,
        ]);
      }),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ContactRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: const Color(0xFF6366F1)),
          const SizedBox(width: 10),
          SizedBox(
            width: 70,
            child: Text(label,
                style: TextStyle(fontSize: 11, color: Colors.blueGrey.shade400)),
          ),
          Expanded(
            child: Text(value,
                style:
                TextStyle(fontSize: 13, color: Colors.blueGrey.shade200)),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// FOOTER
// ─────────────────────────────────────────────

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(color: Colors.blueGrey.shade800),
        const SizedBox(height: 12),
        Center(
          child: Text(
            'Designed & built by Mujahid Jadoon  ·  © ${DateTime.now().year}',
            style: TextStyle(fontSize: 11, color: Colors.blueGrey.shade500),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Text(
            'Flutter · Dart · Deployed as Flutter Web',
            style: TextStyle(fontSize: 10, color: Colors.blueGrey.shade700),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}