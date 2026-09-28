import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'courses_screen.dart';
import 'activities_screen.dart';
import 'profile_screen.dart';

// Tela principal de navegação que gerencia o BottomNavigationBar
// Permite alternar entre as 4 telas da aplicação preservando a navegação
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  // Índice da aba atualmente selecionada (0 = Início, 1 = Cursos, 2 = Atividades, 3 = Perfil)
  int _indiceAtual = 0;

  // Função para alterar a aba programaticamente (usada também pelos cards da HomeScreen)
  void _mudarAba(int novoIndice) {
    setState(() {
      _indiceAtual = novoIndice;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Lista das 4 telas que compõem o fluxo do aplicativo
    final List<Widget> telas = [
      HomeScreen(
        onNavigateToTab: _mudarAba,
      ),
      CoursesScreen(
        onBackToHome: () => _mudarAba(0),
      ),
      const ActivitiesScreen(),
      ProfileScreen(
        onBackToHome: () => _mudarAba(0),
      ),
    ];

    // Scaffold: Mantém a estrutura com a tela atual no corpo e o BottomNavigationBar fixo no rodapé
    return Scaffold(
      // IndexedStack: Mantém o estado de cada tela enquanto alterna suavemente entre elas
      body: IndexedStack(
        index: _indiceAtual,
        children: telas,
      ),

      // === BARRA DE NAVEGAÇÃO INFERIOR (BOTTOM NAVIGATION BAR) ===
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indiceAtual,
        onTap: _mudarAba,
        type: BottomNavigationBarType.fixed, // Mantém os 4 itens visíveis e proporcionais
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF2E7D32), // Verde institucional do item ativo
        unselectedItemColor: Colors.grey.shade500, // Cinza para os itens inativos
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        elevation: 8,
        items: const [
          // Item 1: Início
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Início',
          ),
          // Item 2: Cursos
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: 'Cursos',
          ),
          // Item 3: Atividades
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: 'Atividades',
          ),
          // Item 4: Perfil
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
