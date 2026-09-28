import 'package:flutter/material.dart';

// Tela 4: Perfil (Template 4)
// Exibe os dados do usuário, avatar com ícone e opções de navegação de conta
class ProfileScreen extends StatelessWidget {
  final VoidCallback? onBackToHome;

  const ProfileScreen({super.key, this.onBackToHome});

  @override
  Widget build(BuildContext context) {
    // Scaffold: Estrutura base da tela
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      // AppBar: Barra superior verde com botão voltar, título e sino de notificação
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Retorna para a tela de Início
            if (onBackToHome != null) {
              onBackToHome!();
            } else if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Perfil',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // === SEÇÃO DO AVATAR E NOME DO USUÁRIO ===
            // Como imagem não foi abordada em aula, utiliza-se o ícone nativo account_circle
            Center(
              child: Column(
                children: const [
                  Icon(
                    Icons.account_circle,
                    size: 96,
                    color: Color(0xFF607D8B), // Tom azul acinzentado conforme protótipo
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Aluno IF',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // === LISTA DE OPÇÕES DO PERFIL ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  // Opção 1: Dados pessoais
                  _buildPerfilItem(
                    context: context,
                    icon: Icons.person_outline,
                    title: 'Dados pessoais',
                    onTap: () {},
                  ),
                  const SizedBox(height: 14),

                  // Opção 2: Certificados
                  _buildPerfilItem(
                    context: context,
                    icon: Icons.workspace_premium_outlined,
                    title: 'Certificados',
                    onTap: () {},
                  ),
                  const SizedBox(height: 14),

                  // Opção 3: Configurações
                  _buildPerfilItem(
                    context: context,
                    icon: Icons.settings_outlined,
                    title: 'Configurações',
                    onTap: () {},
                  ),

                  const SizedBox(height: 25),

                  // Opção adicional: Sair da conta (Logout para voltar ao login)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: Colors.red.shade100),
                    ),
                    tileColor: Colors.white,
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const Text(
                      'Sair da Conta',
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/');
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para construir cada item da lista de opções do perfil
  Widget _buildPerfilItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0.5,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(
          icon,
          color: Colors.black87,
          size: 24,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.black38,
          size: 22,
        ),
        onTap: onTap,
      ),
    );
  }
}
