
import 'package:flutter_test/flutter_test.dart';
import 'package:profile_lab/main.dart';

void main() {
  testWidgets('Profile page smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const Towa());

    expect(find.text('Profile'), findsNWidgets(2));
    expect(find.text('Diven'), findsOneWidget);
    expect(find.text('How are you feeling?'), findsOneWidget);
    expect(find.text('Happy'), findsOneWidget);
    expect(find.text('Sad'), findsOneWidget);
  });
}
