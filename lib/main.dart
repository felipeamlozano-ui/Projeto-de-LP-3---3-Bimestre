import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/main_navigation_screen.dart';

// Função principal que inicializa o aplicativo Flutter
void main() {
  runApp(const MeuApp());
}

// Widget raiz da aplicação
// Configura o tema geral, cores institucionais do IF e as rotas de navegação
class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projeto LP3 - 3º Bimestre',
      // Desativa a faixa de debug no canto superior direito
      debugShowCheckedModeBanner: false,
      // Definição do tema padrão com foco no verde institucional
      theme: ThemeData(
        // Cor primária baseada na paleta do Instituto Federal
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20), // Verde escuro
          primary: const Color(0xFF1B5E20),
        ),
        // Cor de fundo padrão para todas as telas
        scaffoldBackgroundColor: const Color(0xFFF5F7F8),
        // Utilização da versão moderna do Material Design
        useMaterial3: true,
      ),
      // Rota inicial da aplicação: Tela de Login
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const MainNavigationScreen(),
      },
    );
  }
}
