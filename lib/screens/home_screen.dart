import 'package:flutter/material.dart';

// Tela 1: Início / Home (Template 1)
// Exibe a saudação institucional, banner verde superior e os cards de acesso rápido
class HomeScreen extends StatelessWidget {
  // Callback opcional para permitir a transição entre abas ao tocar nos cards
  final Function(int)? onNavigateToTab;

  const HomeScreen({super.key, this.onNavigateToTab});

  @override
  Widget build(BuildContext context) {
    // Scaffold: Estrutura base da tela
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // === BANNER SUPERIOR VERDE COM SAUDAÇÃO ===
            Container(
              padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 35),
              decoration: const BoxDecoration(
                color: Color(0xFF1B5E20), // Verde escuro institucional
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Linha com ícones de menu e notificações
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Ícone de menu hambúrguer
                      IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                        onPressed: () {},
                      ),
                      // Ícone de sino de notificações
                      IconButton(
                        icon: const Icon(Icons.notifications_none, color: Colors.white, size: 28),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  // Título principal de boas-vindas
                  const Text(
                    'Olá, Dev!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Subtítulo descritivo
                  const Text(
                    'Pronto para aprender\ne transformar ideias\nem soluções?',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // === SEÇÃO DE CARDS DE RESUMO ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  // Card 1: Meus Cursos
                  _buildDashboardCard(
                    context: context,
                    icon: Icons.menu_book,
                    title: 'Meus Cursos',
                    subtitle: '5 cursos em andamento',
                    onTap: () => onNavigateToTab?.call(1), // Alterna para a aba Cursos
                  ),
                  const SizedBox(height: 16),

                  // Card 2: Atividades
                  _buildDashboardCard(
                    context: context,
                    icon: Icons.assignment_outlined,
                    title: 'Atividades',
                    subtitle: '12 tarefas pendentes',
                    onTap: () => onNavigateToTab?.call(2), // Alterna para a aba Atividades
                  ),
                  const SizedBox(height: 16),

                  // Card 3: Certificados
                  _buildDashboardCard(
                    context: context,
                    icon: Icons.workspace_premium_outlined,
                    title: 'Certificados',
                    subtitle: '3 certificados conquistados',
                    onTap: () => onNavigateToTab?.call(3), // Alterna para a aba Perfil
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar enxuto para construir os cards da tela inicial
  Widget _buildDashboardCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    // Card: Cria o efeito de elevação e bordas suaves
    return Card(
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      // InkWell: Fornece efeito visual de clique (ondulação/ripple)
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Row(
            children: [
              // Container circular com o ícone representativo
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9), // Verde claro de fundo
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF2E7D32),
                  size: 26,
                ),
              ),
              const SizedBox(width: 16),
              // Textos organizados verticalmente (Título e Subtítulo)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
