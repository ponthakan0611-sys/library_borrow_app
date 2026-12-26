import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/library_repository.dart';
import 'models/app_models.dart';

void main() => runApp(const LibraryBorrowApp());

class LibraryBorrowApp extends StatefulWidget {
  const LibraryBorrowApp({super.key});

  @override
  State<LibraryBorrowApp> createState() => _LibraryBorrowAppState();
}

class _LibraryBorrowAppState extends State<LibraryBorrowApp> {
  final LibraryRepository repo = LibraryRepository();

  @override
  void dispose() {
    repo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const corpsBlack = Color(0xFF090B0A);
    const cardSurface = Color(0xFF141817);
    const goldPrimary = Color(0xFFD4AF37);
    const goldSoft = Color(0xFFF3E5AB);
    const tanjiroGreen = Color(0xFF1D6F5A);

    return AnimatedBuilder(
      animation: repo,
      builder: (context, _) {
        final isLoggedIn = repo.currentUser != null;

        return MaterialApp(
          title: 'ระบบยืมคืนหนังสือ • หน่วยพิฆาตอสูร',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark(useMaterial3: true).copyWith(
            scaffoldBackgroundColor: corpsBlack,
            colorScheme: const ColorScheme.dark(
              primary: goldPrimary,
              onPrimary: Color(0xFF12100A),
              secondary: tanjiroGreen,
              onSecondary: Color(0xFFE9F7F2),
              surface: cardSurface,
              onSurface: Color(0xFFF6F1E3),
              outline: Color(0xFF7A6126),
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xCC090B0A),
              foregroundColor: goldSoft,
              elevation: 0,
              centerTitle: false,
              titleTextStyle: TextStyle(
                fontFamily: 'Georgia',
                color: goldPrimary,
                fontSize: 19,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              ),
              shape: Border(
                bottom: BorderSide(color: Color(0x66D4AF37), width: 1.2),
              ),
            ),
            cardTheme: CardThemeData(
              color: const Color(0xE8141817),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0x66D4AF37), width: 1),
              ),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                backgroundColor: goldPrimary,
                foregroundColor: const Color(0xFF12100A),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                textStyle: const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.5),
              ),
            ),
            outlinedButtonTheme: OutlinedButtonThemeData(
              style: OutlinedButton.styleFrom(
                foregroundColor: goldSoft,
                side: const BorderSide(color: tanjiroGreen, width: 1.2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: const Color(0xE8141817),
              labelStyle: const TextStyle(color: goldSoft),
              hintStyle: const TextStyle(color: Color(0xFF9C9178)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0x66D4AF37)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: tanjiroGreen, width: 1.8),
              ),
            ),
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: const Color(0xF0111615),
              indicatorColor: const Color(0x3D1D6F5A),
              iconTheme: WidgetStateProperty.resolveWith((states) {
                final active = states.contains(WidgetState.selected);
                return IconThemeData(color: active ? goldPrimary : const Color(0xFF9C9178));
              }),
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                final active = states.contains(WidgetState.selected);
                return TextStyle(
                  fontSize: 12,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  color: active ? goldSoft : const Color(0xFF9C9178),
                );
              }),
            ),
          ),
          home: isLoggedIn
              ? HomeShell(repo: repo)
              : LoginGateScreen(repo: repo),
        );
      },
    );
  }
}

class DemonSlayerBackground extends StatefulWidget {
  final Widget child;
  final bool animateParticles;

  const DemonSlayerBackground({
    super.key,
    required this.child,
    this.animateParticles = true,
  });

  @override
  State<DemonSlayerBackground> createState() => _DemonSlayerBackgroundState();
}

class _DemonSlayerBackgroundState extends State<DemonSlayerBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 7),
  )..repeat();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF0B1C22),
                Color(0xFF090B0A),
                Color(0xFF1F0A0B),
              ],
            ),
          ),
        ),
        IgnorePointer(
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.15),
                radius: 1.05,
                colors: [
                  Color(0x2ED4AF37),
                  Color(0x181D6F5A),
                  Color(0x00090B0A),
                ],
              ),
            ),
          ),
        ),
        if (widget.animateParticles)
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (context, _) => CustomPaint(
                painter: _DemonSlayerPainter(progress: _ctrl.value),
              ),
            ),
          ),
        widget.child,
      ],
    );
  }
}

class _DemonSlayerPainter extends CustomPainter {
  final double progress;
  const _DemonSlayerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    const cell = 56.0;
    final checkerPaint = Paint()..color = const Color(0x0E1D6F5A);
    final borderPaint = Paint()
      ..color = const Color(0x10D4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    final cols = (size.width / cell).ceil() + 1;
    final rows = (size.height / cell).ceil() + 1;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final rect = Rect.fromLTWH(c * cell, r * cell, cell, cell);
        if ((r + c) % 2 == 0) {
          canvas.drawRect(rect, checkerPaint);
        }
        canvas.drawRect(rect, borderPaint);
      }
    }

    final phase = progress * 2 * math.pi;
    final center = Offset(size.width * 0.5, size.height * 0.46);
    final clashPulse = 0.5 + 0.5 * math.sin(phase * 2);

    for (int w = 0; w < 3; w++) {
      final t = (progress * 1.35 + w * 0.24) % 1.0;
      final path = Path();
      final startX = -size.width * 0.15 + t * size.width * 0.62;
      final baseY = size.height * (0.34 + w * 0.11);
      path.moveTo(startX, baseY);
      for (double dx = 0; dx <= size.width * 0.34; dx += 18) {
        final dy = math.sin((dx / 45) + phase * 2 + w) * (16 + w * 4);
        path.lineTo(startX + dx, baseY + dy);
      }
      final alpha = ((1.0 - (t - 0.55).abs() * 1.8).clamp(0.0, 1.0) * 0.48 * 255).round();
      canvas.drawPath(
        path,
        Paint()
          ..color = Color.fromARGB(alpha, 54, 196, 224)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.2 - w * 0.6
          ..strokeCap = StrokeCap.round,
      );
    }

    for (int w = 0; w < 3; w++) {
      final t = (progress * 1.35 + w * 0.24) % 1.0;
      final path = Path();
      final startX = size.width * 1.15 - t * size.width * 0.62;
      final baseY = size.height * (0.62 - w * 0.11);
      path.moveTo(startX, baseY);
      for (double dx = 0; dx <= size.width * 0.34; dx += 18) {
        final dy = math.cos((dx / 42) - phase * 2 + w) * (16 + w * 4);
        path.lineTo(startX - dx, baseY + dy);
      }
      final alpha = ((1.0 - (t - 0.55).abs() * 1.8).clamp(0.0, 1.0) * 0.50 * 255).round();
      canvas.drawPath(
        path,
        Paint()
          ..color = Color.fromARGB(alpha, 255, 108, 56)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.4 - w * 0.6
          ..strokeCap = StrokeCap.round,
      );
    }

    final slashT = (progress * 2.0) % 1.0;
    final slashAlpha = ((1.0 - (slashT - 0.5).abs() * 2.0).clamp(0.0, 1.0) * 0.45 * 255)
        .round();
    final slashPaint = Paint()
      ..color = Color.fromARGB(slashAlpha, 255, 240, 190)
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx - 150 * slashT, center.dy + 95 * slashT),
      Offset(center.dx + 150 * slashT, center.dy - 95 * slashT),
      slashPaint,
    );
    canvas.drawLine(
      Offset(center.dx - 130 * slashT, center.dy - 80 * slashT),
      Offset(center.dx + 130 * slashT, center.dy + 80 * slashT),
      slashPaint..color = Color.fromARGB((slashAlpha * 0.7).round(), 120, 235, 255),
    );

    final shockRadius = 26 + clashPulse * 54;
    canvas.drawCircle(
      center,
      shockRadius,
      Paint()
        ..color = Color.fromARGB(((1 - clashPulse) * 90).round(), 255, 214, 102)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    const burstCount = 14;
    for (int i = 0; i < burstCount; i++) {
      final angle = (i / burstCount) * 2 * math.pi + phase * 0.7;
      final dist = 16 + ((progress * 140 + i * 29) % 130);
      final pt = Offset(
        center.dx + math.cos(angle) * dist,
        center.dy + math.sin(angle) * dist * 0.72,
      );
      final sparkColor = i % 3 == 0
          ? const Color(0x88FFE699)
          : (i % 3 == 1 ? const Color(0x8842D4F5) : const Color(0x88FF6B3D));
      canvas.drawCircle(pt, (i % 2 == 0) ? 2.4 : 1.5, Paint()..color = sparkColor);
    }

    const sparks = 18;
    for (int i = 0; i < sparks; i++) {
      final seed = (i * 59) % 100;
      final wave = math.sin(phase + i * 0.8) * 18;
      final x = (((seed / 100) * size.width) + wave) % size.width;
      final y = size.height - ((progress * size.height * 0.45) + i * 73) % size.height;
      final color = i % 2 == 0 ? const Color(0x4442D4F5) : const Color(0x44FF7A45);
      canvas.drawCircle(Offset(x < 0 ? x + size.width : x, y), 1.6, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant _DemonSlayerPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class LoginGateScreen extends StatelessWidget {
  final LibraryRepository repo;
  const LoginGateScreen({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return DemonSlayerBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('DEMON SLAYER • LIBRARY')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: AuthTab(repo: repo),
          ),
        ),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  final LibraryRepository repo;
  const HomeShell({super.key, required this.repo});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = widget.repo.currentUser;
    final isAdmin = user?.role == UserRole.admin;

    final pages = <Widget>[
      BooksTab(repo: widget.repo),
      HistoryTab(repo: widget.repo),
      if (isAdmin) AdminTab(repo: widget.repo),
    ];

    final destinations = <NavigationDestination>[
      const NavigationDestination(icon: Icon(Icons.auto_stories), label: 'คัมภีร์หนังสือ'),
      const NavigationDestination(icon: Icon(Icons.history), label: 'ยืม/คืน & บันทึก'),
      if (isAdmin)
        const NavigationDestination(
          icon: Icon(Icons.shield),
          label: 'เสาหลักผู้ดูแล',
        ),
    ];

    final safeIndex = tabIndex.clamp(0, pages.length - 1);

    return DemonSlayerBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('DEMON SLAYER • LIBRARY'),
          actions: [
            if (user != null)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Chip(
                        visualDensity: VisualDensity.compact,
                        backgroundColor: const Color(0x441D6F5A),
                        side: const BorderSide(color: Color(0x99D4AF37)),
                        label: Text(
                          'UID ${user.uid} • ${isAdmin ? 'เสาหลัก' : user.fullName}',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() => tabIndex = 0);
                        widget.repo.logout();
                      },
                      child: const Text('ออก'),
                    ),
                  ],
                ),
              ),
          ],
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: pages[safeIndex],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: safeIndex,
          onDestinationSelected: (idx) => setState(() => tabIndex = idx),
          destinations: destinations,
        ),
      ),
    );
  }
}

class _BookCover extends StatelessWidget {
  final BookItem book;
  final double width;
  final double height;

  const _BookCover({
    required this.book,
    this.width = 64,
    this.height = 92,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF14382F), Color(0xFF1E170D)],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0x99D4AF37)),
      ),
      alignment: Alignment.center,
      child: const Icon(Icons.auto_stories, color: Color(0xFFD4AF37), size: 28),
    );

    final url = book.coverUrl.trim();
    if (url.isEmpty) return fallback;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return SizedBox(
            width: width,
            height: height,
            child: const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
      ),
    );
  }
}

class BooksTab extends StatefulWidget {
  final LibraryRepository repo;
  const BooksTab({super.key, required this.repo});

  @override
  State<BooksTab> createState() => _BooksTabState();
}

class _BooksTabState extends State<BooksTab> {
  final TextEditingController _titleSearchCtrl = TextEditingController();
  final FocusNode _titleSearchFocus = FocusNode();
  String _titleQuery = '';
  String? _selectedCategory; // null = หน้าแรกแบบแยกหมวดเป็นชั้นๆ

  @override
  void dispose() {
    _titleSearchCtrl.dispose();
    _titleSearchFocus.dispose();
    super.dispose();
  }

  void _showMsg(BuildContext context, String msg, {bool error = false}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? const Color(0xFF7A1C1C) : const Color(0xFF14382F),
      ),
    );
  }

  String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();

  void _clearTitleSearch() {
    _titleSearchCtrl.clear();
    setState(() => _titleQuery = '');
    _titleSearchFocus.requestFocus();
  }

  void _openBookDetail(BuildContext context, BookItem b) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF121817),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        side: BorderSide(color: Color(0x88D4AF37)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _BookCover(book: b, width: 92, height: 132),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          b.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFF3E5AB),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text('ผู้แต่ง: ${b.author}'),
                        Text('หมวดหมู่: ${b.category}'),
                        Text('ปีที่พิมพ์: ${b.year} • ${b.pages} หน้า'),
                        const SizedBox(height: 8),
                        Chip(
                          backgroundColor: b.isAvailable
                              ? const Color(0x441D6F5A)
                              : const Color(0x449E2A2B),
                          label: Text(b.isAvailable ? 'ว่าง' : 'ถูกยืมแล้ว'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'รายละเอียดคัมภีร์',
                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD4AF37)),
              ),
              const SizedBox(height: 6),
              Text(
                b.description.isEmpty ? 'ไม่มีรายละเอียดเพิ่มเติม' : b.description,
                style: const TextStyle(color: Color(0xFFEAE2CE), height: 1.5),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: b.isAvailable
                      ? () {
                          final err = widget.repo.borrowBook(b.id);
                          Navigator.pop(ctx);
                          _showMsg(
                            context,
                            err ?? 'ยืม "${b.title}" สำเร็จ',
                            error: err != null,
                          );
                        }
                      : null,
                  child: const Text('ยืมเล่มนี้'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _categoryBadge(String category) {
    final Color bg;
    switch (category) {
      case 'นิตยสาร':
        bg = const Color(0xDD1D6F5A);
        break;
      case 'หนังสือพิมพ์':
        bg = const Color(0xDDB85D19);
        break;
      default:
        bg = const Color(0xDDB3261E);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        category,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _shelfCard(BuildContext context, BookItem b) {
    return SizedBox(
      width: 158,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _openBookDetail(context, b),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _BookCover(book: b, width: double.infinity, height: double.infinity),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: _categoryBadge(b.category),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xCC090B0A),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: b.isAvailable
                                ? const Color(0xFF5CE1B8)
                                : const Color(0xFFE06D53),
                          ),
                        ),
                        child: Text(
                          b.isAvailable ? 'ว่าง' : 'ถูกยืม',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: b.isAvailable
                                ? const Color(0xFF5CE1B8)
                                : const Color(0xFFE06D53),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      b.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF3E5AB),
                        fontSize: 13,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      b.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Color(0xFFAFA693), fontSize: 11),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          minimumSize: const Size(0, 30),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: b.isAvailable
                            ? () {
                                final err = widget.repo.borrowBook(b.id);
                                _showMsg(
                                  context,
                                  err ?? 'ยืม "${b.title}" สำเร็จ',
                                  error: err != null,
                                );
                              }
                            : null,
                        child: Text(
                          b.isAvailable ? 'ยืม' : 'ถูกยืมแล้ว',
                          style: const TextStyle(fontSize: 12),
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
    );
  }

  Widget _shelfSection(
    BuildContext context, {
    required String title,
    required List<BookItem> items,
    required String filterKey,
  }) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 8),
          child: Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFF3E5AB),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '(${items.length})',
                style: const TextStyle(color: Color(0xFFAFA693), fontSize: 13),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () => setState(() => _selectedCategory = filterKey),
                icon: const Icon(Icons.chevron_right, size: 18),
                label: const Text('ดูทั้งหมด'),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 266,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _shelfCard(context, items[i]),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _norm(_titleQuery);
    final allBooks = widget.repo.books;

    final filtered = allBooks.where((b) {
      if (q.isEmpty) return true;
      return _norm(b.title).contains(q) ||
          _norm(b.author).contains(q) ||
          _norm(b.category).contains(q);
    }).toList();

    final availableBooks = filtered.where((b) => b.isAvailable).toList();
    final bookItems = filtered.where((b) => b.category == 'หนังสือ').toList();
    final magazines = filtered.where((b) => b.category == 'นิตยสาร').toList();
    final newspapers = filtered.where((b) => b.category == 'หนังสือพิมพ์').toList();

    final categories = ['ทั้งหมด', 'พร้อมยืม', 'หนังสือ', 'นิตยสาร', 'หนังสือพิมพ์'];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _titleSearchCtrl,
                focusNode: _titleSearchFocus,
                textInputAction: TextInputAction.search,
                onChanged: (v) => setState(() => _titleQuery = v),
                onSubmitted: (v) => setState(() => _titleQuery = v),
                decoration: InputDecoration(
                  labelText: 'ค้นหาชื่อ / ผู้แต่ง / หมวดหมู่',
                  hintText: 'เช่น หนังสือ, นิตยสาร, หนังสือพิมพ์...',
                  prefixIcon: const Icon(Icons.auto_stories, color: Color(0xFFD4AF37)),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_titleQuery.isNotEmpty)
                        IconButton(
                          tooltip: 'ล้างคำค้นหา',
                          icon: const Icon(Icons.close, color: Color(0xFFF3E5AB)),
                          onPressed: _clearTitleSearch,
                        ),
                      IconButton(
                        tooltip: 'ค้นหา',
                        icon: const Icon(Icons.search, color: Color(0xFFD4AF37)),
                        onPressed: () => setState(() => _titleQuery = _titleSearchCtrl.text),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('หน้าแรก (แยกหมวด)'),
                      selected: _selectedCategory == null,
                      onSelected: (_) => setState(() => _selectedCategory = null),
                    ),
                    ...categories.map(
                      (cat) => Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: _selectedCategory == cat,
                          onSelected: (_) => setState(() => _selectedCategory = cat),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'ไม่พบรายการที่ตรงกับคำค้นหา',
                        style: TextStyle(color: Color(0xFFD8D0BE)),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () {
                          _clearTitleSearch();
                          setState(() => _selectedCategory = null);
                        },
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text('รีเซ็ต'),
                      ),
                    ],
                  ),
                )
              : _selectedCategory == null
                  ? ListView(
                      padding: const EdgeInsets.only(bottom: 24),
                      children: [
                        _shelfSection(
                          context,
                          title: 'รวมทั้งหมด',
                          items: filtered,
                          filterKey: 'ทั้งหมด',
                        ),
                        _shelfSection(
                          context,
                          title: 'พร้อมยืม',
                          items: availableBooks,
                          filterKey: 'พร้อมยืม',
                        ),
                        _shelfSection(
                          context,
                          title: 'หนังสือ',
                          items: bookItems,
                          filterKey: 'หนังสือ',
                        ),
                        _shelfSection(
                          context,
                          title: 'นิตยสาร',
                          items: magazines,
                          filterKey: 'นิตยสาร',
                        ),
                        _shelfSection(
                          context,
                          title: 'หนังสือพิมพ์',
                          items: newspapers,
                          filterKey: 'หนังสือพิมพ์',
                        ),
                      ],
                    )
                  : Builder(
                      builder: (context) {
                        final list = switch (_selectedCategory) {
                          'พร้อมยืม' => availableBooks,
                          'หนังสือ' => bookItems,
                          'นิตยสาร' => magazines,
                          'หนังสือพิมพ์' => newspapers,
                          _ => filtered,
                        };
                        return GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 200,
                            mainAxisExtent: 272,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: list.length,
                          itemBuilder: (context, i) => _shelfCard(context, list[i]),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}

class HistoryTab extends StatefulWidget {
  final LibraryRepository repo;
  const HistoryTab({super.key, required this.repo});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  final Set<int> _returningIds = <int>{};

  String _fmt(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  void _showReturnMsg(BuildContext context, String msg, {bool error = false}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? const Color(0xFF7A1C1C) : const Color(0xFF14382F),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.repo.currentUser == null) {
      return const Center(
        child: Text('กรุณาเข้าสู่ระบบเพื่อดูประวัติและคืนหนังสือ'),
      );
    }
    final list = widget.repo.recordsForCurrentUser();
    if (list.isEmpty) return const Center(child: Text('ยังไม่มีประวัติการยืมคืน'));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final r = list[i];
        final isBusy = _returningIds.contains(r.id);

        return Card(
          key: ValueKey('record_${r.id}'),
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(
              r.bookTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFF3E5AB)),
            ),
            subtitle: Text(
              'ผู้ยืม: ${r.userName} | ยืม: ${_fmt(r.borrowDate)}'
              '${r.returnDate != null ? ' | คืน: ${_fmt(r.returnDate!)}' : ' | ยังไม่คืน'}',
            ),
            trailing: r.isReturned
                ? const Chip(label: Text('คืนแล้ว'))
                : OutlinedButton(
                    onPressed: isBusy
                        ? null
                        : () {
                            setState(() => _returningIds.add(r.id));
                            final err = widget.repo.returnBook(r.id);
                            setState(() => _returningIds.remove(r.id));
                            _showReturnMsg(
                              context,
                              err ?? 'คืน "${r.bookTitle}" แล้ว',
                              error: err != null,
                            );
                          },
                    child: Text(isBusy ? 'กำลังคืน...' : 'คืน'),
                  ),
          ),
        );
      },
    );
  }
}

class AuthTab extends StatefulWidget {
  final LibraryRepository repo;
  final VoidCallback? onAuthSuccess;
  const AuthTab({super.key, required this.repo, this.onAuthSuccess});

  @override
  State<AuthTab> createState() => _AuthTabState();
}

class _AuthTabState extends State<AuthTab> {
  bool isRegister = false;
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  String? message;
  String? createdUid;

  @override
  void dispose() {
    userCtrl.dispose();
    passCtrl.dispose();
    nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('เข้าสู่ระบบ')),
              ButtonSegment(value: true, label: Text('สมัครสมาชิก')),
            ],
            selected: {isRegister},
            onSelectionChanged: (s) {
              setState(() {
                isRegister = s.first;
                message = null;
                createdUid = null;
              });
            },
          ),
          const SizedBox(height: 16),
          if (isRegister)
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'ชื่อ-นามสกุล'),
            ),
          if (isRegister) const SizedBox(height: 12),
          TextField(
            controller: userCtrl,
            decoration: const InputDecoration(labelText: 'ชื่อผู้ใช้ (username)'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: passCtrl,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'รหัสผ่าน'),
          ),
          const SizedBox(height: 16),
          if (isRegister)
            FilledButton(
              onPressed: () {
                final res = widget.repo.register(
                  username: userCtrl.text,
                  password: passCtrl.text,
                  fullName: nameCtrl.text,
                );
                if (res.error != null) {
                  setState(() {
                    message = res.error;
                    createdUid = null;
                  });
                } else {
                  setState(() {
                    createdUid = res.createdUser?.uid;
                    message = 'สมัครสมาชิกสำเร็จ ได้รับ UID ประจำตัวแล้ว';
                  });
                }
              },
              child: const Text('สร้างบัญชีและรับ UID'),
            )
          else
            FilledButton(
              onPressed: () {
                final err = widget.repo.login(userCtrl.text, passCtrl.text);
                if (err == null) {
                  userCtrl.clear();
                  passCtrl.clear();
                  setState(() {
                    message = null;
                    createdUid = null;
                  });
                  widget.onAuthSuccess?.call();
                } else {
                  setState(() => message = err);
                }
              },
              child: const Text('เข้าสู่ระบบ'),
            ),
          if (createdUid != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF14241F),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0x99D4AF37)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'UID ประจำตัวบัญชีของคุณ',
                        style: TextStyle(fontSize: 12, color: Color(0xFFD8D0BE)),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        createdUid!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 3,
                          color: Color(0xFFF3E5AB),
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    tooltip: 'คัดลอก UID',
                    icon: const Icon(Icons.copy, color: Color(0xFFD4AF37)),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: createdUid!));
                      if (!context.mounted) return;
                      final messenger = ScaffoldMessenger.of(context);
                      messenger.clearSnackBars();
                      messenger.showSnackBar(
                        const SnackBar(content: Text('คัดลอก UID แล้ว')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
          if (message != null) ...[
            const SizedBox(height: 12),
            Text(message!, style: const TextStyle(color: Color(0xFFF3A683))),
          ],
        ],
      ),
    );
  }
}

class AdminTab extends StatefulWidget {
  final LibraryRepository repo;
  const AdminTab({super.key, required this.repo});

  @override
  State<AdminTab> createState() => _AdminTabState();
}

class _AdminTabState extends State<AdminTab> {
  final titleCtrl = TextEditingController();
  final authorCtrl = TextEditingController();
  String selectedCategory = 'หนังสือ';
  final yearCtrl = TextEditingController(text: '2026');
  final pagesCtrl = TextEditingController(text: '240');
  final descCtrl = TextEditingController();
  final coverCtrl = TextEditingController();
  String? msg;

  @override
  void dispose() {
    titleCtrl.dispose();
    authorCtrl.dispose();
    yearCtrl.dispose();
    pagesCtrl.dispose();
    descCtrl.dispose();
    coverCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borrowed = widget.repo.activeBorrowedRecords;
    final members = widget.repo.users;
    final books = widget.repo.books;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'เพิ่มรายการใหม่',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF3E5AB)),
        ),
        const SizedBox(height: 8),
        TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'ชื่อเรื่อง')),
        const SizedBox(height: 8),
        TextField(controller: authorCtrl, decoration: const InputDecoration(labelText: 'ผู้แต่ง / สำนักพิมพ์')),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: selectedCategory,
          decoration: const InputDecoration(labelText: 'หมวดหมู่'),
          items: const [
            DropdownMenuItem(value: 'หนังสือ', child: Text('หนังสือ')),
            DropdownMenuItem(value: 'นิตยสาร', child: Text('นิตยสาร')),
            DropdownMenuItem(value: 'หนังสือพิมพ์', child: Text('หนังสือพิมพ์')),
          ],
          onChanged: (v) {
            if (v != null) setState(() => selectedCategory = v);
          },
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: yearCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'ปีที่พิมพ์'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: pagesCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: coverCtrl,
          decoration: const InputDecoration(labelText: 'ลิงก์รูปปก (URL)'),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: descCtrl,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'รายละเอียด'),
        ),
        const SizedBox(height: 10),
        FilledButton(
          onPressed: () {
            final err = widget.repo.addBook(
              titleCtrl.text,
              authorCtrl.text,
              category: selectedCategory,
              year: int.tryParse(yearCtrl.text.trim()) ?? 2026,
              pages: int.tryParse(pagesCtrl.text.trim()) ?? 200,
              description: descCtrl.text,
              coverUrl: coverCtrl.text,
            );
            setState(() => msg = err ?? 'เพิ่มเรียบร้อย');
            if (err == null) {
              titleCtrl.clear();
              authorCtrl.clear();
              descCtrl.clear();
              coverCtrl.clear();
            }
          },
          child: const Text('เพิ่มรายการ'),
        ),
        if (msg != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(msg!)),
        const Divider(height: 32, color: Color(0x55D4AF37)),
        Text(
          'รายการทั้งหมด (${books.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF3E5AB)),
        ),
        ...books.map(
          (b) => ListTile(
            leading: _BookCover(book: b, width: 40, height: 58),
            title: Text(b.title),
            subtitle: Text('${b.author} • ${b.category} • ${b.isAvailable ? 'ว่าง' : 'ถูกยืม'}'),
          ),
        ),
        const Divider(height: 32, color: Color(0x55D4AF37)),
        Text(
          'รายการที่ถูกยืม (${borrowed.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF3E5AB)),
        ),
        ...borrowed.map((r) => ListTile(title: Text(r.bookTitle), subtitle: Text('ผู้ยืม: ${r.userName}'))),
        const Divider(height: 32, color: Color(0x55D4AF37)),
        Text(
          'ข้อมูลสมาชิกทั้งหมด (${members.length})',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF3E5AB)),
        ),
        ...members.map(
          (u) => ListTile(
            title: Text(u.fullName),
            subtitle: Text('UID ${u.uid} • ${u.username} • ${u.role.name}'),
          ),
        ),
      ],
    );
  }
}