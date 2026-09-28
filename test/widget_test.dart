import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_lp3/main.dart';

void main() {
  testWidgets('Verifica renderização da tela de login e navegação para home', (WidgetTester tester) async {
    // Constrói a aplicação
    await tester.pumpWidget(const MeuApp());

    // Verifica se os elementos da tela de Login aparecem
    expect(find.text('Bem-vindo(a)!'), findsOneWidget);
    expect(find.text('ENTRAR'), findsOneWidget);

    // Clica no botão de ENTRAR
    await tester.tap(find.text('ENTRAR'));
    await tester.pumpAndSettle();

    // Verifica se a tela principal carregou com a saudação "Olá, Dev!"
    expect(find.text('Olá, Dev!'), findsOneWidget);
    expect(find.text('Meus Cursos'), findsOneWidget);
  });
}
