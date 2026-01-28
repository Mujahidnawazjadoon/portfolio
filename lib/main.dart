import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mujahid Jadoon – Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF020617),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final contentWidth = width > 1100 ? 1000.0 : width * 0.9;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: contentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
                _TopNav(),
                SizedBox(height: 24),
                _HeroSection(),
                SizedBox(height: 32),
                _AboutSection(),
                SizedBox(height: 32),
                _SkillsSection(),
                SizedBox(height: 32),
                _ProjectsSection(),
                SizedBox(height: 32),
                _ExperienceSection(),
                SizedBox(height: 32),
                _CertsAndEducationSection(),
                SizedBox(height: 32),
                _ContactSection(),
                SizedBox(height: 24),
                _Footer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopNav extends StatelessWidget {
  const _TopNav();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF020617).withOpacity(0.9),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF4F46E5), Color(0xFF22C1C3)],
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                'MJ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Mujahid Jadoon',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    final profilePic = Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF4F46E5), Color(0xFF22C1C3)],
            ),
            border: Border.all(color: Colors.blueGrey.shade200, width: 2),
          ),
          padding: const EdgeInsets.all(3),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF020617),
              border: Border.all(color: Colors.blueGrey.shade700),
            ),
            clipBehavior: Clip.antiAlias,
            child: ClipOval(
              child: Image.asset(
                'assets/profile.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Mujahid Jadoon',
          style: TextStyle(
            fontSize: 11,
            color: Colors.blueGrey.shade300,
          ),
        ),
      ],
    );

    final heroContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF020617),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.blueGrey.shade400),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF4ADE80), Color(0xFF22C55E)],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Open to opportunities',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.blueGrey.shade200,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 30,
              height: 1.2,
              fontWeight: FontWeight.w600,
            ),
            children: [
              const TextSpan(text: "Hi, I'm "),
              TextSpan(
                text: 'Mujahid Jadoon\n',
                style: TextStyle(
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: [
                        Color(0xFF22D3EE),
                        Color(0xFF6366F1),
                        Color(0xFFA855F7),
                      ],
                    ).createShader(const Rect.fromLTWH(0, 0, 200, 40)),
                ),
              ),
              const TextSpan(text: 'a '),
              TextSpan(
                text: 'Flutter Developer',
                style: TextStyle(
                  foreground: Paint()
                    ..shader = const LinearGradient(
                      colors: [
                        Color(0xFF22D3EE),
                        Color(0xFF6366F1),
                        Color(0xFFA855F7),
                      ],
                    ).createShader(const Rect.fromLTWH(0, 0, 200, 40)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Flutter developer with 2+ years of experience building production-ready '
              'mobile applications and a strong background in cybersecurity. I focus on '
              'clean architecture, secure operations, and smooth user experiences.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.blueGrey.shade200,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              child: const Text('View Projects'),
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              child: const Text('Contact Me'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _HeroMeta(label: 'Location', value: 'Abbottabad, Pakistan'),
            const SizedBox(width: 16),
            _HeroMeta(label: 'Experience', value: '2+ years'),
            const SizedBox(width: 16),
            _HeroMeta(
              label: 'Email',
              value: 'mujahidnawazjadoon@gmail.com',
            ),
          ],
        ),
      ],
    );

    final sideCard = Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: const Color(0xFF020617),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(22)),
                gradient: SweepGradient(
                  colors: [
                    Color(0xFF4F46E5),
                    Color(0xFF22D3EE),
                    Color(0xFFF97316),
                    Color(0xFF4F46E5),
                  ],
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                'MJ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Quick snapshot',
              style: TextStyle(
                fontSize: 13,
                color: Colors.blueGrey.shade200,
              ),
            ),
            const SizedBox(height: 6),
            const _BulletLine(
                'Strong in Flutter, Dart, Android (Java/Kotlin)'),
            const _BulletLine(
                'Experience with secure app development & automation'),
            const _BulletLine(
                'Google Cybersecurity & multiple security certifications'),
          ],
        ),
      ),
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                profilePic,
                const SizedBox(width: 24),
                Expanded(child: heroContent),
              ],
            ),
          ),
          const SizedBox(width: 24),
          SizedBox(width: 320, child: sideCard),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: profilePic),
        const SizedBox(height: 20),
        sideCard,
        const SizedBox(height: 20),
        heroContent,
      ],
    );
  }
}

class _HeroMeta extends StatelessWidget {
  final String label;
  final String value;

  const _HeroMeta({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              letterSpacing: 1.4,
              color: Colors.blueGrey.shade300,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _SectionShell extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const _SectionShell({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF020617),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                letterSpacing: 1.3,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.blueGrey.shade300,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'About',
      subtitle: 'Flutter developer with a cybersecurity background.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;

          final leftText = Text(
            'I am a Flutter developer building production-ready mobile applications. My work focuses '
                'on performance, scalability, and secure operations, combining clean architecture and solid state management practices with '
                'modern UI/UX principles.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.blueGrey.shade200,
              height: 1.6,
            ),
          );

          final rightText = Text(
            'Alongside mobile development, I have hands-on experience in '
                'cybersecurity, including vulnerability assessment, incident '
                'response, and secure automation using Linux and SQL. I am '
                'actively expanding my skills through professional certifications '
                'while working on real-world Flutter projects such as secure input '
                'tools, e-commerce apps, and admin dashboards.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.blueGrey.shade200,
              height: 1.6,
            ),
          );

          if (isWide) {
            // Side-by-side on wide screens, use Expanded only horizontally.
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: leftText),
                const SizedBox(width: 18),
                Expanded(child: rightText),
              ],
            );
          }

          // Stacked on narrow screens, no Expanded (avoid flex in unbounded height).
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              leftText,
              const SizedBox(height: 18),
              rightText,
            ],
          );
        },
      ),
    );
  }
}

class _SkillsSection extends StatelessWidget {
  const _SkillsSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'Skills',
      subtitle: 'Technologies and tools I use.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 650;

          Widget groupBox(String title, List<String> chips) {
            return Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF020617),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueGrey.shade600),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.3,
                      color: Colors.blueGrey.shade300,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: chips
                        .map(
                          (c) => Chip(
                        label: Text(
                          c,
                          style: const TextStyle(fontSize: 11),
                        ),
                        backgroundColor: const Color(0xFF020617),
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: Colors.blueGrey.shade600,
                          ),
                        ),
                      ),
                    )
                        .toList(),
                  ),
                ],
              ),
            );
          }

          final groups = [
            groupBox('Languages', const ['Dart', 'Java', 'Kotlin', 'SQL']),
            groupBox('Frontend', const [
              'Flutter',
              'Material Design',
              'Responsive Layouts',
              'Fluid Animations',
            ]),
            groupBox('Backend', const [
              'REST APIs',
              'Firebase Integration',
              'SQLite',
              'Encrypted Local Storage',
            ]),
            groupBox('Tools', const [
              'Git',
              'GitHub',
              'Linux',
              'Automation / CI/CD',
              'WorkManager',
            ]),
          ];

          if (isWide) {
            // On wide screens, place groups in a 2x2 grid with horizontal flex only.
            return Column(
              children: [
                Row(
                  children: [
                    Expanded(child: groups[0]),
                    Expanded(child: groups[1]),
                  ],
                ),
                Row(
                  children: [
                    Expanded(child: groups[2]),
                    Expanded(child: groups[3]),
                  ],
                ),
              ],
            );
          }

          // On narrow screens, stack groups vertically without Expanded.
          return Column(
            children: groups
                .map(
                  (g) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: g,
              ),
            )
                .toList(),
          );
        },
      ),
    );
  }
}

class _ProjectsSection extends StatelessWidget {
  const _ProjectsSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'Projects',
      subtitle: 'Selected work that represents my skills.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 900;

          final cards = [
            _ProjectCard(
              title: 'Delivery Wallae – Smart Food Discovery & Ordering',
              featured: true,
              description:
                      'Cross-platform Flutter application designed for seamless food browsing '
                      'and real-time order tracking, featuring a clean, lime-accented UI for '
                      'an intuitive user experience.',
              bullets: const [
                'Dynamic Menu System: '
                    'Implemented a categorized food discovery interface '
                    '(Burgers, Pizza, Coffee) with automated price calculations '
                    'for multi-item orders.'

                'State-Managed Cart & Orders: '
                    'Developed an interactive ordering flow allowing users '
                    'to customize quantities and monitor Active Orders through '
                    'a dedicated tracking dashboard.',
              ],
              videoAsset: 'assets/6.mp4',
              label: 'Delivery Wallae demo',
            ),
            _ProjectCard(
              title: 'Tribu Perfumes – E‑Commerce Storefront',
              description:
              'Professional Flutter storefront for an online perfume brand with a '
                  'smooth shopping experience and multi‑page product flows.',
              bullets: const [
                'Built with Flutter, Dart, Material Design.',
                'Multi‑page product listing and detail views with fluid navigation.',
                'Focused on responsive layouts and visually appealing UI.',
              ],
              videoAsset: 'assets/5.mp4',
              label: 'Tribu Perfumes demo',
            ),
            _ProjectCard(
              title: 'Cesta Trips & Admin Dashboards',
              description:
              'Travel booking prototypes and financial dashboards showcasing '
                  'data‑driven interfaces and admin workflows.',
              bullets: const [
                'Built with Flutter, REST APIs, charts and data visualization.',
                'Implemented stay‑spot discovery and location‑based filtering UX.',
                'Created dashboards with real‑time sales charts and transaction history.',
              ],
              videoAsset: 'assets/3.mp4',
              label: 'Cesta Trips demo',
            ),
          ];

          if (isWide) {
            return Row(
              children: cards
                  .map(
                    (c) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: c,
                  ),
                ),
              )
                  .toList(),
            );
          }

          return Column(
            children: cards
                .map(
                  (c) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: c,
              ),
            )
                .toList(),
          );
        },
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF020617),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.blueGrey.shade700),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProjectVideo(assetPath: videoAsset, label: label),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (featured)
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.green.shade400),
                    color: Colors.green.withOpacity(0.07),
                  ),
                  child: const Text(
                    'FEATURED',
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: 1.3,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.blueGrey.shade200,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 6),
          ...bullets.map(
                (b) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• ', style: TextStyle(fontSize: 12)),
                Expanded(
                  child: Text(
                    b,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blueGrey.shade200,
                      height: 1.5,
                    ),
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
        if (mounted) {
          setState(() {
            _initialized = true;
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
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
        onTap: _togglePlay,
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: _initialized
                  ? VideoPlayer(_controller)
                  : Container(
                color: const Color(0xFF020617),
                alignment: Alignment.center,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(
                    Colors.blueGrey.shade300,
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blueGrey.shade600),
                color: Colors.black.withOpacity(0.15),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _playing
                        ? Icons.pause_circle_filled_rounded
                        : Icons.play_circle_fill_rounded,
                    size: 40,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.blueGrey.shade100,
                      shadows: const [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.black,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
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

class _ExperienceSection extends StatelessWidget {
  const _ExperienceSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'Experience',
      subtitle: 'Work experience.',
      child: Column(
        children: const [
          _TimelineItem(
            title: 'Flutter Developer (Cohort Member)',
            subtitle:
            'URRAAN – Runway to Digital Flight · Abbottabad · 08/2024 – 11/2024',
            bullets: [
              'Developed production‑ready Flutter applications with a focus on performance and scalability.',
              'Applied clean architecture and state management (Provider/Bloc) to keep codebases maintainable.',
              'Worked on hybrid solutions integrating Native Android components with Flutter interfaces.',
              'Designed responsive UI/UX using Material Design principles.',
            ],
          ),
        ],
      ),
    );
  }
}

class _CertsAndEducationSection extends StatelessWidget {
  const _CertsAndEducationSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'Certifications & Education',
      subtitle: 'Formal learning and professional training.',
      child: Column(
        children: const [
          _TimelineItem(
            title: 'Certifications',
            subtitle: '2024 – 2025',
            bullets: [
              'Google Cybersecurity Professional Certificate (Coursera) – includes Linux, SQL and hands‑on security labs.',
              'Cybersecurity Certification – Tata Group/Datacom.',
              'Real World with Flutter (Mobile Development) – MindLuster.',
              'Linux 100 & Programming 100 (Server Admin & OOP) – TCM.',
              'Introduction to CIP – OPSWAT Academy.',
            ],
          ),
          _TimelineItem(
            title: 'Bachelor of Science in Software Engineering',
            subtitle:
            'Abbottabad University of Science and Technology (AUST) · Graduating 06/2025',
            bullets: [
              'Studying core computer science, software engineering, and application development.',
              'Focused on mobile development, secure systems, and modern software practices.',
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
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF22D3EE), Color(0xFF6366F1)],
                ),
              ),
            ),
            Container(
              width: 2,
              height: 60,
              color: Colors.blueGrey.shade700,
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey.shade300,
                  ),
                ),
                const SizedBox(height: 6),
                ...bullets.map(
                      (b) => Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(fontSize: 12)),
                      Expanded(
                        child: Text(
                          b,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blueGrey.shade200,
                            height: 1.5,
                          ),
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
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection();

  @override
  Widget build(BuildContext context) {
    return _SectionShell(
      title: 'Contact',
      subtitle: 'Easy ways to reach me.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;

          final left = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'If you’d like to talk about opportunities, collaborations, or just say hi, '
                    'feel free to reach out.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.blueGrey.shade200,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 12),
              const _ContactRow(
                label: 'Email',
                value: 'mujahidnawazjadoon@gmail.com',
              ),
              const _ContactRow(
                label: 'LinkedIn',
                value: 'linkedin.com/in/mujahidnawazjadoon',
              ),
              const _ContactRow(
                label: 'GitHub',
                value: 'github.com/jaidee12', // replace with real
              ),
            ],
          );

          final right = Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.blueGrey.shade700),
              color: const Color(0xFF020617),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Note',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey.shade300,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'This is a static portfolio deployed as a Flutter web app. '
                      'For now, just contact me directly via email or LinkedIn.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.blueGrey.shade200,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          );

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: left),
                const SizedBox(width: 18),
                SizedBox(width: 260, child: right),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              left,
              const SizedBox(height: 16),
              right,
            ],
          );
        },
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final String label;
  final String value;

  const _ContactRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.blueGrey.shade300,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    return Center(
      child: Text(
        '© $year Mujahid Jadoon. All rights reserved.',
        style: TextStyle(
          fontSize: 11,
          color: Colors.blueGrey.shade400,
        ),
      ),
    );
  }
}

class _BulletLine extends StatelessWidget {
  final String text;
  const _BulletLine(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 12)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: Colors.blueGrey.shade200,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}