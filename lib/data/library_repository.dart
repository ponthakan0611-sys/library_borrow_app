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
    // หนังสือ (5 เล่ม)
    const BookItem(
      id: 1,
      title: 'พื้นฐาน Flutter และ Dart',
      author: 'ทีมวิศวกรรม',
      category: 'หนังสือ',
      year: 2025,
      pages: 312,
      description: 'ปูพื้นฐานการสร้างแอปข้ามแพลตฟอร์มด้วย Flutter, Widget Lifecycle และการจัดการ State แบบเข้าใจง่าย',
      coverUrl: 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 2,
      title: 'การออกแบบฐานข้อมูลเชิงสัมพันธ์',
      author: 'อ.สมศักดิ์',
      category: 'หนังสือ',
      year: 2024,
      pages: 278,
      description: 'ครอบคลุม E-R Diagram, Normalization, SQL Query และการออกแบบ Schema สำหรับระบบขนาดกลางถึงใหญ่',
      coverUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 3,
      title: 'วิศวกรรมซอฟต์แวร์เบื้องต้น',
      author: 'อ.วิภา',
      category: 'หนังสือ',
      year: 2024,
      pages: 256,
      description: 'วงจรการพัฒนาซอฟต์แวร์ UML การวางแผน Requirement การทดสอบระบบ และการดูแลรักษาโค้ด',
      coverUrl: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 4,
      title: 'โครงสร้างข้อมูลและอัลกอริทึม',
      author: 'ดร.กิตติพงษ์',
      category: 'หนังสือ',
      year: 2025,
      pages: 410,
      description: 'เจาะลึก Array, Linked List, Tree, Graph, Sorting และเทคนิคการวิเคราะห์ Time/Space Complexity',
      coverUrl: 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 5,
      title: 'Docker และ DevOps ภาคปฏิบัติ',
      author: 'คุณธนากร',
      category: 'หนังสือ',
      year: 2026,
      pages: 294,
      description: 'เรียนรู้การเขียน Dockerfile, Docker Compose, CI/CD Pipeline และการ Deploy เซอร์วิสอย่างเป็นระบบ',
      coverUrl: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),

    // นิตยสาร (3 เล่ม)
    const BookItem(
      id: 6,
      title: 'นิตยสาร Tech & AI ฉบับที่ 18',
      author: 'กองบรรณาธิการ Tech',
      category: 'นิตยสาร',
      year: 2026,
      pages: 118,
      description: 'สรุปเทรนด์ AI Agent, Edge Computing และสัมภาษณ์นักพัฒนาซอฟต์แวร์รุ่นใหม่',
      coverUrl: 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 7,
      title: 'นิตยสาร Design Craft ฉบับพิเศษ',
      author: 'สตูดิโอสร้างสรรค์',
      category: 'นิตยสาร',
      year: 2025,
      pages: 96,
      description: 'รวมไอเดียจัดเลย์เอาต์ UI/UX, ระบบสี และงานกราฟิกแนวญี่ปุ่นร่วมสมัย',
      coverUrl: 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 8,
      title: 'นิตยสาร Maker & IoT Monthly',
      author: 'ชุมชนฮาร์ดแวร์',
      category: 'นิตยสาร',
      year: 2026,
      pages: 104,
      description: 'โปรเจกต์ ESP32, เซ็นเซอร์วัดค่าสิ่งแวดล้อม และเทคนิคบัดกรีวงจรให้ทนทาน',
      coverUrl: 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),

    // หนังสือพิมพ์ (2 เล่ม)
    const BookItem(
      id: 9,
      title: 'หนังสือพิมพ์รายวัน เศรษฐกิจดิจิทัล',
      author: 'ฝ่ายข่าวเศรษฐกิจ',
      category: 'หนังสือพิมพ์',
      year: 2026,
      pages: 32,
      description: 'รายงานตลาดเทคโนโลยี การลงทุนโครงสร้างพื้นฐานคลาวด์ และนโยบายดิจิทัลประจำวัน',
      coverUrl: 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=600&q=80',
      isAvailable: true,
    ),
    const BookItem(
      id: 10,
      title: 'หนังสือพิมพ์ความมั่นคงไซเบอร์',
      author: 'สำนักข่าวไซเบอร์',
      category: 'หนังสือพิมพ์',
      year: 2026,
      pages: 28,
      description: 'สรุปช่องโหว่สำคัญรายสัปดาห์ แนวทางรับมือ Ransomware และกรณีศึกษาจากองค์กรจริง',
      coverUrl: 'https://images.unsplash.com/photo-1504711434969-e33886168f5c?auto=format&fit=crop&w=600&q=80',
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
      final category = _normalizeSearchText(book.category);
      final idText = book.id.toString();

      return title.contains(normalizedQuery) ||
          author.contains(normalizedQuery) ||
          category.contains(normalizedQuery) ||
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

  void logout() {
    currentUser = null;
    notifyListeners();
  }

  ({String? error, UserAccount? createdUser}) register({
    required String username,
    required String password,
    required String fullName,
  }) {
    final u = username.trim().toLowerCase();
    final name = fullName.trim();

    if (name.isEmpty || u.isEmpty || password.isEmpty) {
      return (
        error: 'กรุณากรอกชื่อ-นามสกุล ชื่อผู้ใช้ และรหัสผ่านให้ครบถ้วน',
        createdUser: null,
      );
    }
    if (_users.any((item) => item.username.toLowerCase() == u)) {
      return (error: 'ชื่อผู้ใช้นี้ถูกใช้งานแล้ว', createdUser: null);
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
    currentUser = created;
    notifyListeners();
    return (error: null, createdUser: created);
  }

  String? borrowBook(int bookId) {
    final user = currentUser;
    if (user == null) {
      return 'กรุณาเข้าสู่ระบบก่อนยืมหนังสือ';
    }

    final bookIndex = _books.indexWhere((b) => b.id == bookId);
    if (bookIndex == -1) return 'ไม่พบรายการนี้';

    final book = _books[bookIndex];
    if (!book.isAvailable) return 'รายการนี้ถูกยืมไปแล้ว';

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
    final recordIndex = _records.indexWhere((r) => r.id == recordId);
    if (recordIndex == -1) return 'ไม่พบรายการยืมนี้';

    final record = _records[recordIndex];
    if (record.isReturned) return 'รายการนี้คืนแล้ว';

    _records[recordIndex] = record.copyWith(returnDate: DateTime.now());

    final bookIndex = _books.indexWhere((b) => b.id == record.bookId);
    if (bookIndex != -1) {
      _books[bookIndex] = _books[bookIndex].copyWith(isAvailable: true);
    }

    notifyListeners();
    return null;
  }

  String? addBook(
    String title,
    String author, {
    String category = 'หนังสือ',
    int year = 2026,
    int pages = 200,
    String description = '',
    String coverUrl = '',
  }) {
    final t = title.trim();
    final a = author.trim();
    if (t.isEmpty || a.isEmpty) {
      return 'กรุณากรอกชื่อและผู้แต่งให้ครบถ้วน';
    }

    _books.add(
      BookItem(
        id: _nextBookId(),
        title: t,
        author: a,
        category: category.trim().isEmpty ? 'หนังสือ' : category.trim(),
        year: year,
        pages: pages <= 0 ? 200 : pages,
        description: description.trim().isEmpty
            ? 'ยังไม่มีคำอธิบายเพิ่มเติมสำหรับรายการนี้'
            : description.trim(),
        coverUrl: coverUrl.trim(),
        isAvailable: true,
      ),
    );
    notifyListeners();
    return null;
  }
}
