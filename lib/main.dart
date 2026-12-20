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
    const obsidianBg = Color(0xFF0B0B0D);
    const cardSurface = Color(0xFF15141A);
    const goldPrimary = Color(0xFFD4AF37);
    const goldSoft = Color(0xFFF3E5AB);

    return AnimatedBuilder(
      animation: repo,
      builder: (context, _) {
        return MaterialApp(
          title: 'ระบบยืมคืนหนังสือ',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark(useMaterial3: true).copyWith(
            scaffoldBackgroundColor: obsidianBg,
            colorScheme: const ColorScheme.dark(
              primary: goldPrimary,
              onPrimary: Color(0xFF12100A),
              secondary: goldSoft,
              surface: cardSurface,
              onSurface: Color(0xFFF6F1E3),
              outline: Color(0xFF7A6126),
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: obsidianBg,
              foregroundColor: goldSoft,
              elevation: 0,
              centerTitle: false,
              titleTextStyle: TextStyle(
                fontFamily: 'Georgia',
                color: goldPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.6,
              ),
              shape: Border(
                bottom: BorderSide(color: Color(0x55D4AF37), width: 1),
              ),
            ),
            cardTheme: CardThemeData(
              color: cardSurface,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0x55D4AF37), width: 1),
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
                side: const BorderSide(color: goldPrimary),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: cardSurface,
              labelStyle: const TextStyle(color: goldSoft),
              hintStyle: const TextStyle(color: Color(0xFF9C9178)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0x66D4AF37)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: goldPrimary, width: 1.6),
              ),
            ),
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: cardSurface,
              indicatorColor: const Color(0x33D4AF37),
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
          home: HomeShell(repo: repo),
        );
      },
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
      if (isAdmin)
        AdminTab(repo: widget.repo)
      else if (user == null)
        AuthTab(
          repo: widget.repo,
          onAuthSuccess: () => setState(() => tabIndex = 0),
        ),
    ];

    final destinations = <NavigationDestination>[
      const NavigationDestination(icon: Icon(Icons.menu_book), label: 'รายการหนังสือ'),
      const NavigationDestination(icon: Icon(Icons.history), label: 'ยืม/คืน & ประวัติ'),
      if (isAdmin)
        const NavigationDestination(
          icon: Icon(Icons.admin_panel_settings),
          label: 'ผู้ดูแลระบบ',
        )
      else if (user == null)
        const NavigationDestination(
          icon: Icon(Icons.login),
          label: 'เข้าสู่ระบบ/สมัคร',
        ),
    ];

    final safeIndex = tabIndex.clamp(0, pages.length - 1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('LIBRARY BORROW'),
        actions: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(
                children: [
                  Chip(
                    label: Text(
                      '${user.fullName} • UID ${user.uid} (${isAdmin ? 'Admin' : 'สมาชิก'})',
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () {
                      widget.repo.logout();
                      setState(() => tabIndex = 0);
                    },
                    child: const Text('ออกจากระบบ'),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: pages[safeIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: safeIndex,
        onDestinationSelected: (idx) => setState(() => tabIndex = idx),
        destinations: destinations,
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
  bool? _onlyAvailable;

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
        backgroundColor: error ? const Color(0xFF7A1C1C) : const Color(0xFF2B2412),
      ),
    );
  }

  String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();

  void _clearTitleSearch() {
    _titleSearchCtrl.clear();
    setState(() => _titleQuery = '');
    _titleSearchFocus.requestFocus();
  }

  void _resetAll() {
    _titleSearchCtrl.clear();
    setState(() {
      _titleQuery = '';
      _onlyAvailable = null;
    });
  }

  List<TextSpan> _highlightTitle(String title, String query, TextStyle baseStyle) {
    final q = _norm(query);
    if (q.isEmpty) return [TextSpan(text: title, style: baseStyle)];

    final lower = title.toLowerCase();
    final spans = <TextSpan>[];
    int start = 0;

    while (start < title.length) {
      final idx = lower.indexOf(q, start);
      if (idx == -1) {
        spans.add(TextSpan(text: title.substring(start), style: baseStyle));
        break;
      }
      if (idx > start) {
        spans.add(TextSpan(text: title.substring(start, idx), style: baseStyle));
      }
      spans.add(
        TextSpan(
          text: title.substring(idx, idx + q.length),
          style: baseStyle.copyWith(
            backgroundColor: const Color(0x55D4AF37),
            color: const Color(0xFFFFF3C4),
          ),
        ),
      );
      start = idx + q.length;
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final q = _norm(_titleQuery);
    final allBooks = widget.repo.books;

    final books = allBooks.where((b) {
      final matchStatus = _onlyAvailable == null || b.isAvailable == _onlyAvailable;
      if (!matchStatus) return false;
      if (q.isEmpty) return true;
      return _norm(b.title).contains(q);
    }).toList();

    if (q.isNotEmpty) {
      books.sort((a, b) {
        final aStart = _norm(a.title).startsWith(q) ? 0 : 1;
        final bStart = _norm(b.title).startsWith(q) ? 0 : 1;
        return aStart != bStart ? aStart.compareTo(bStart) : a.title.compareTo(b.title);
      });
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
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
                  labelText: 'ค้นหาชื่อหนังสือ',
                  hintText: 'พิมพ์ชื่อหนังสือที่ต้องการ...',
                  prefixIcon: const Icon(Icons.menu_book, color: Color(0xFFD4AF37)),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_titleQuery.isNotEmpty)
                        IconButton(
                          tooltip: 'ล้างชื่อหนังสือ',
                          icon: const Icon(Icons.close, color: Color(0xFFF3E5AB)),
                          onPressed: _clearTitleSearch,
                        ),
                      IconButton(
                        tooltip: 'ค้นหาชื่อหนังสือ',
                        icon: const Icon(Icons.search, color: Color(0xFFD4AF37)),
                        onPressed: () => setState(() => _titleQuery = _titleSearchCtrl.text),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ChoiceChip(
                    label: const Text('ทั้งหมด'),
                    selected: _onlyAvailable == null,
                    onSelected: (_) => setState(() => _onlyAvailable = null),
                  ),
                  ChoiceChip(
                    label: const Text('ว่าง'),
                    selected: _onlyAvailable == true,
                    onSelected: (_) => setState(() => _onlyAvailable = true),
                  ),
                  ChoiceChip(
                    label: const Text('ถูกยืมแล้ว'),
                    selected: _onlyAvailable == false,
                    onSelected: (_) => setState(() => _onlyAvailable = false),
                  ),
                  Text(
                    'พบ ${books.length} / ${allBooks.length} เล่ม',
                    style: const TextStyle(color: Color(0xFFD8D0BE), fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: books.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'ไม่พบชื่อหนังสือที่ตรงกับคำค้นหา',
                        style: TextStyle(color: Color(0xFFD8D0BE)),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _resetAll,
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text('แสดงหนังสือทั้งหมด'),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: books.length,
                  itemBuilder: (context, i) {
                    final b = books[i];
                    return Card(
                      key: ValueKey('book_${b.id}'),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        title: RichText(
                          text: TextSpan(
                            children: _highlightTitle(
                              b.title,
                              _titleQuery,
                              const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFF3E5AB),
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        subtitle: Text('ผู้แต่ง: ${b.author}'),
                        trailing: Wrap(
                          spacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Chip(
                              label: Text(b.isAvailable ? 'ว่าง' : 'ถูกยืมแล้ว'),
                              backgroundColor: b.isAvailable
                                  ? const Color(0x26D4AF37)
                                  : const Color(0x33B87333),
                              side: BorderSide(
                                color: b.isAvailable
                                    ? const Color(0x99D4AF37)
                                    : const Color(0x99C97A3D),
                              ),
                            ),
                            FilledButton(
                              onPressed: b.isAvailable
                                  ? () {
                                      final err = widget.repo.borrowBook(b.id);
                                      _showMsg(
                                        context,
                                        err ?? 'ยืมหนังสือ "${b.title}" สำเร็จ',
                                        error: err != null,
                                      );
                                    }
                                  : null,
                              child: const Text('ยืมหนังสือ'),
                            ),
                          ],
                        ),
                      ),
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
        backgroundColor: error ? const Color(0xFF7A1C1C) : const Color(0xFF2B2412),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.repo.currentUser == null) {
      return const Center(
        child: Text('กรุณาเข้าสู่ระบบที่แท็บ "เข้าสู่ระบบ/สมัคร" เพื่อดูประวัติและคืนหนังสือ'),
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
                              err ?? 'คืนหนังสือ "${r.bookTitle}" แล้ว',
                              error: err != null,
                            );
                          },
                    child: Text(isBusy ? 'กำลังคืน...' : 'คืนหนังสือ'),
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
                color: const Color(0xFF1A1710),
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
          const SizedBox(height: 20),
          const Text(
            'บัญชีตัวอย่าง: admin / 123 (UID 100001), somchai / 123 (UID 100002), suda / 123 (UID 100003)',
          ),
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
  String? msg;

  @override
  void dispose() {
    titleCtrl.dispose();
    authorCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final borrowed = widget.repo.activeBorrowedRecords;
    final members = widget.repo.users;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'เพิ่มรายการหนังสือใหม่',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFF3E5AB)),
        ),
        const SizedBox(height: 8),
        TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'ชื่อหนังสือ')),
        const SizedBox(height: 8),
        TextField(controller: authorCtrl, decoration: const InputDecoration(labelText: 'ผู้แต่ง')),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () {
            final err = widget.repo.addBook(titleCtrl.text, authorCtrl.text);
            setState(() => msg = err ?? 'เพิ่มหนังสือเรียบร้อย');
            if (err == null) {
              titleCtrl.clear();
              authorCtrl.clear();
            }
          },
          child: const Text('เพิ่มหนังสือ'),
        ),
        if (msg != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(msg!)),
        const Divider(height: 32, color: Color(0x55D4AF37)),
        Text(
          'รายการหนังสือที่ถูกยืม (${borrowed.length})',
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