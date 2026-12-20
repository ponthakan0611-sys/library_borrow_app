import 'package:flutter_test/flutter_test.dart';
import 'package:library_borrow_app/main.dart';

void main() {
  testWidgets('LibraryBorrowApp builds and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const LibraryBorrowApp());
    expect(find.text('LIBRARY BORROW'), findsOneWidget);
  });
}