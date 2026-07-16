import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_layout/main.dart';

void main() {
  testWidgets('App menampilkan layar login', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Masuk'), findsWidgets);
    expect(find.text('Selamat Datang'), findsOneWidget);
  });
}
