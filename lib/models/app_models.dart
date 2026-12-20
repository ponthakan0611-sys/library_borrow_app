enum UserRole { member, admin }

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
  final bool isAvailable;

  const BookItem({
    required this.id,
    required this.title,
    required this.author,
    required this.isAvailable,
  });

  BookItem copyWith({bool? isAvailable}) {
    return BookItem(
      id: id,
      title: title,
      author: author,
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

  BorrowRecord copyWith({DateTime? returnDate}) {
    return BorrowRecord(
      id: id,
      userId: userId,
      bookId: bookId,
      bookTitle: bookTitle,
      userName: userName,
      borrowDate: borrowDate,
      returnDate: returnDate ?? this.returnDate,
    );
  }
}