
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freely_play/main.dart';

void main() {
  testWidgets('Freely Play muestra la pantalla de inicio', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: FreelyPlayApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Buenas vibras.'), findsOneWidget);
    expect(find.text('Buscar'), findsOneWidget);
    expect(find.text('Biblioteca'), findsOneWidget);
    expect(find.text('Selecciona una canción'), findsOneWidget);
    expect(find.text('BUENAS VIBRAS'), findsOneWidget);
  });
}
