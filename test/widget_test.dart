import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:aarfin/main.dart';
import 'package:aarfin/core/utils/app_state_controller.dart';

void main() {
  testWidgets('AarFin App Login Screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppStateController(),
        child: const AarFinApp(),
      ),
    );

    // Verify that the login portal header is visible.
    expect(find.text('AarFin Portal'), findsOneWidget);
    expect(find.text('Sign In to Dashboard'), findsOneWidget);
  });
}
