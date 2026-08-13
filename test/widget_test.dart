import 'package:flutter_test/flutter_test.dart';
import 'package:ayudas_la_virginia/main.dart';

void main() {
  testWidgets('muestra el tablero principal y navegación', (tester) async {
    await tester.pumpWidget(const AyudasApp());
    expect(find.text('Ayudas La Virginia'), findsOneWidget);
    expect(find.text('Pedir ayuda'), findsOneWidget);
    expect(find.text('Mapa'), findsOneWidget);
  });

  test('calcula correctamente cantidades faltantes', () {
    final need = Need('Colchonetas', 'Alojamiento', 10, delivered: 4);
    expect(need.missing, 6);
  });
}
