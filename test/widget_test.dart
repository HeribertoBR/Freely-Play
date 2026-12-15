
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:freely_play/main.dart';

void main() {
  testWidgets('Freely Play muestra la pantalla de inicio', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: FreelyPlayApp(),
      ),
    );

    await tester.pumpAndSettle();

    // Encabezado principal.
    expect(find.text('BUENAS VIBRAS'), findsOneWidget);
    expect(find.text('Tu música,\ntu espacio.'), findsOneWidget);

    // Primera sección.
    expect(find.text('Acceso rápido'), findsOneWidget);

    // Navegación principal.
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Buscar'), findsOneWidget);
    expect(find.text('Biblioteca'), findsOneWidget);

    // Acceso a configuración.
    expect(find.byTooltip('Configuración'), findsOneWidget);

    // Localizar el área desplazable de Inicio.
    final scrollable = find.descendant(
      of: find.byType(CustomScrollView),
      matching: find.byType(Scrollable),
    );

    // Comprobar secciones inferiores desplazándose.
    await tester.scrollUntilVisible(
      find.text('Para descubrir'),
      300,
      scrollable: scrollable,
    );

    expect(find.text('Para descubrir'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Tu espacio musical'),
      300,
      scrollable: scrollable,
    );

    expect(find.text('Tu espacio musical'), findsOneWidget);
  });
}
