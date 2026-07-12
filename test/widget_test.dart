import 'package:flutter_test/flutter_test.dart';
import 'package:pet_nest/main.dart';

void main() {
  testWidgets('login screen renders on app startup', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome Back! 👋'), findsOneWidget);
    expect(find.text('Login to PetNest'), findsOneWidget);
  });
}
