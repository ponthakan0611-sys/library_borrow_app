enum UserRole { admin, member }

class UserAccount {
  final int id;
  final String uid;
  final String username;
  final String password;
  final String fullName;
  final UserRole role;

  const UserAccount({
    required this.id,
    required this.uid,
    required this.username,
    required this.password,
    required this.fullName,
    required this.role,
  });
}

class BookItem {
  final int id;
  final String title;
  final String author;
  final String category;
  final int year;
  final int pages;
  final String description;
  final String coverUrl;
  final bool isAvailable;

  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    this.category = 'ทั่วไป',
    this.year = 2025,
    this.pages = 200,
    this.description = '',
    this.coverUrl = '',
    required this.isAvailable,
  });

  BookItem copyWith({
    int? id,
    String? title,
    String? author,
    String? category,
    int? year,
    int? pages,
    String? description,
    String? coverUrl,
    bool? isAvailable,
  }) {
    return BookItem(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      year: year ?? this.year,
      pages: pages ?? this.pages,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}

class BorrowRecord {
  final int id;
  final int userId;
  final int bookId;
  final String bookTitle;
  final String userName;
  final DateTime borrowDate;
  final DateTime? returnDate;

  const BorrowRecord({
    required this.id,
    required this.userId,
    required this.bookId,
    required this.bookTitle,
    required this.userName,
    required this.borrowDate,
    this.returnDate,
  });

  bool get isReturned => returnDate != null;

  BorrowRecord copyWith({
    int? id,
    int? userId,
    int? bookId,
    String? bookTitle,
    String? userName,
    DateTime? borrowDate,
    DateTime? returnDate,
  }) {
    return BorrowRecord(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      bookId: bookId ?? this.bookId,
      bookTitle: bookTitle ?? this.bookTitle,
      userName: userName ?? this.userName,
      borrowDate: borrowDate ?? this.borrowDate,
      returnDate: returnDate ?? this.returnDate,
    );
  }
}