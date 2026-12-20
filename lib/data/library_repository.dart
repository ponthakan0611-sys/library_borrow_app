import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/app_models.dart';

class LibraryRepository extends ChangeNotifier {
  final Random _rng = Random.secure();

  final List<UserAccount> _users = [
    const UserAccount(
      id: 1,
      uid: '100001',
      username: 'admin',
      password: '123',
      fullName: 'ผู้ดูแลระบบ',
      role: UserRole.admin,
    ),
    const UserAccount(
      id: 2,
      uid: '100002',
      username: 'somchai',
      password: '123',
      fullName: 'สมชาย ใจดี',
      role: UserRole.member,
    ),
    const UserAccount(
      id: 3,
      uid: '100003',
      username: 'suda',
      password: '123',
      fullName: 'สุดา รักอ่าน',
      role: UserRole.member,
    ),
  ];

  final List<BookItem> _books = [
    const BookItem(
      id: 1,
      title: 'พื้นฐาน Flutter และ Dart',
      author: 'ทีมวิศวกรรม',
      isAvailable: true,
    ),
    const BookItem(
      id: 2,
      title: 'การออกแบบฐานข้อมูลเชิงสัมพันธ์',
      author: 'อ.สมศักดิ์',
      isAvailable: true,
    ),
    const BookItem(
      id: 3,
      title: 'วิศวกรรมซอฟต์แวร์เบื้องต้น',
      author: 'อ.วิภา',
      isAvailable: true,
    ),
  ];

  final List<BorrowRecord> _records = [
    BorrowRecord(
      id: 1,
      userId: 2,
      bookId: 1,
      bookTitle: 'พื้นฐาน Flutter และ Dart',
      userName: 'สมชาย ใจดี',
      borrowDate: DateTime.now().subtract(const Duration(days: 3)),
      returnDate: DateTime.now().subtract(const Duration(days: 1)),
    ),
    BorrowRecord(
      id: 2,
      userId: 3,
      bookId: 2,
      bookTitle: 'การออกแบบฐานข้อมูลเชิงสัมพันธ์',
      userName: 'สุดา รักอ่าน',
      borrowDate: DateTime.now().subtract(const Duration(days: 10)),
      returnDate: DateTime.now().subtract(const Duration(days: 5)),
    ),
    BorrowRecord(
      id: 3,
      userId: 2,
      bookId: 3,
      bookTitle: 'วิศวกรรมซอฟต์แวร์เบื้องต้น',
      userName: 'สมชาย ใจดี',
      borrowDate: DateTime.now().subtract(const Duration(days: 14)),
      returnDate: DateTime.now().subtract(const Duration(days: 9)),
    ),
  ];

  UserAccount? currentUser;

  List<UserAccount> get users => List.unmodifiable(_users);
  List<BookItem> get books => List.unmodifiable(_books);
  List<BorrowRecord> get records => List.unmodifiable(_records);
  List<BorrowRecord> get activeBorrowedRecords =>
      _records.where((r) => !r.isReturned).toList();

  String _normalizeSearchText(String input) =>
      input.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();

  String _generateUniqueUid() {
    String candidate;
    do {
      candidate = (_rng.nextInt(900000) + 100000).toString();
    } while (_users.any((u) => u.uid == candidate));
    return candidate;
  }

  int _nextUserId() => _users.isEmpty
      ? 1
      : _users.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

  int _nextBookId() => _books.isEmpty
      ? 1
      : _books.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

  int _nextRecordId() => _records.isEmpty
      ? 1
      : _records.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;

  List<BookItem> searchBooks({String query = '', bool? onlyAvailable}) {
    final normalizedQuery = _normalizeSearchText(query);

    final results = _books.where((book) {
      final matchesStatus =
          onlyAvailable == null || book.isAvailable == onlyAvailable;
      if (!matchesStatus) return false;
      if (normalizedQuery.isEmpty) return true;

      final title = _normalizeSearchText(book.title);
      final author = _normalizeSearchText(book.author);
      final idText = book.id.toString();

      return title.contains(normalizedQuery) ||
          author.contains(normalizedQuery) ||
          idText == normalizedQuery;
    }).toList();

    if (normalizedQuery.isNotEmpty) {
      results.sort((a, b) {
        final aStarts =
            _normalizeSearchText(a.title).startsWith(normalizedQuery) ? 0 : 1;
        final bStarts =
            _normalizeSearchText(b.title).startsWith(normalizedQuery) ? 0 : 1;
        if (aStarts != bStarts) return aStarts.compareTo(bStarts);
        return a.title.compareTo(b.title);
      });
    }

    return results;
  }

  List<BorrowRecord> recordsForCurrentUser() {
    final user = currentUser;
    if (user == null) return [];
    if (user.role == UserRole.admin) return records;
    return _records.where((r) => r.userId == user.id).toList();
  }

  String? login(String username, String password) {
    final u = username.trim().toLowerCase();
    if (u.isEmpty || password.isEmpty) {
      return 'กรุณากรอกชื่อผู้ใช้และรหัสผ่านให้ครบถ้วน';
    }
    try {
      currentUser = _users.firstWhere(
        (item) =>
            item.username.toLowerCase() == u && item.password == password,
      );
      notifyListeners();
      return null;
    } catch (_) {
      return 'ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง';
    }
  }

  ({String? error, UserAccount? createdUser}) register({
    required String username,
    required String password,
    required String fullName,
  }) {
    final u = username.trim();
    final name = fullName.trim();
    if (u.isEmpty || password.isEmpty || name.isEmpty) {
      return (
        error: 'กรุณากรอกข้อมูลสมัครสมาชิกให้ครบถ้วน',
        createdUser: null,
      );
    }
    if (_users.any((item) => item.username.toLowerCase() == u.toLowerCase())) {
      return (error: 'ชื่อผู้ใช้นี้มีอยู่ในระบบแล้ว', createdUser: null);
    }

    final created = UserAccount(
      id: _nextUserId(),
      uid: _generateUniqueUid(),
      username: u,
      password: password,
      fullName: name,
      role: UserRole.member,
    );
    _users.add(created);
    notifyListeners();
    return (error: null, createdUser: created);
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }

  String? addBook(String title, String author) {
    final t = title.trim();
    final a = author.trim();
    if (t.isEmpty || a.isEmpty) {
      return 'กรุณากรอกชื่อหนังสือและผู้แต่งให้ครบถ้วน';
    }
    _books.add(
      BookItem(
        id: _nextBookId(),
        title: t,
        author: a,
        isAvailable: true,
      ),
    );
    notifyListeners();
    return null;
  }

  String? borrowBook(int bookId) {
    final user = currentUser;
    if (user == null) return 'กรุณาเข้าสู่ระบบก่อนยืมหนังสือ';
    final bookIndex = _books.indexWhere((b) => b.id == bookId);
    if (bookIndex == -1) return 'ไม่พบหนังสือเล่มนี้';
    final book = _books[bookIndex];
    if (!book.isAvailable) {
      return 'หนังสือเล่มนี้ถูกยืมไปแล้ว ไม่สามารถยืมซ้ำได้';
    }

    _books[bookIndex] = book.copyWith(isAvailable: false);
    _records.insert(
      0,
      BorrowRecord(
        id: _nextRecordId(),
        userId: user.id,
        bookId: book.id,
        bookTitle: book.title,
        userName: user.fullName,
        borrowDate: DateTime.now(),
      ),
    );
    notifyListeners();
    return null;
  }

  String? returnBook(int recordId) {
    final recIndex = _records.indexWhere((r) => r.id == recordId);
    if (recIndex == -1) return 'ไม่พบรายการยืมนี้';
    final rec = _records[recIndex];
    if (rec.returnDate != null) return 'รายการนี้คืนหนังสือไปแล้ว';

    final now = DateTime.now();
    _records[recIndex] = rec.copyWith(returnDate: now);

    final hasOtherActiveLoan = _records.any(
      (r) => r.bookId == rec.bookId && r.returnDate == null,
    );
    if (!hasOtherActiveLoan) {
      final bookIndex = _books.indexWhere((b) => b.id == rec.bookId);
      if (bookIndex != -1) {
        _books[bookIndex] = _books[bookIndex].copyWith(isAvailable: true);
      }
    }
    notifyListeners();
    return null;
  }
}