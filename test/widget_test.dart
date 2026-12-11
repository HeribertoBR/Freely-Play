
import 'package:flutter_test/flutter_test.dart';
import 'package:freely_play/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
void main() {
  testWidgets('Freely Play inicia correctamente', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: FreelyPlayApp(),
      ),
    );

    expect(find.text('Freely Play - Inicio'), findsOneWidget);
  });
}
