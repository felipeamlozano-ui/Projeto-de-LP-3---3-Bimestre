import 'package:flutter/material.dart';

// Modelo de dados simples para representar uma Atividade
class AtividadeItem {
  final String titulo;
  final String prazo;
  final String status; // 'Pendente' ou 'Concluído'
  final bool importante;

  const AtividadeItem({
    required this.titulo,
    required this.prazo,
    required this.status,
    this.importante = false,
  });
}

// Tela 3: Atividades (Template 3)
// Apresenta banner informativo verde, campo de busca, filtros horizontais e lista de tarefas
class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  // Filtro selecionado atualmente
  String _filtroAtual = 'Todas';
  final TextEditingController _buscaController = TextEditingController();

  // Lista de atividades baseadas no protótipo da atividade
  final List<AtividadeItem> _todasAtividades = const [
    AtividadeItem(
      titulo: 'Exercício de Kotlin',
      prazo: 'Prazo: 18/08',
      status: 'Pendente',
    ),
    AtividadeItem(
      titulo: 'Projeto Flutter',
      prazo: 'Prazo: 22/08',
      status: 'Pendente',
      importante: true,
    ),
    AtividadeItem(
      titulo: 'Quiz - Componentes',
      prazo: 'Prazo: 25/08',
      status: 'Concluído',
    ),
    AtividadeItem(
      titulo: 'Desenvolvimento Mobile',
      prazo: 'Prazo: 30/08',
      status: 'Pendente',
    ),
    AtividadeItem(
      titulo: 'Lógica de Programação',
      prazo: 'Prazo: 05/09',
      status: 'Pendente',
    ),
  ];

  @override
  void dispose() {
    _buscaController.dispose();
    super.dispose();
  }

  // Retorna a lista filtrada tanto pelo texto da busca quanto pela categoria selecionada
  List<AtividadeItem> get _atividadesFiltradas {
    final query = _buscaController.text.toLowerCase();
    return _todasAtividades.where((item) {
      final correspondeBusca = item.titulo.toLowerCase().contains(query) ||
          item.prazo.toLowerCase().contains(query);

      if (!correspondeBusca) return false;

      if (_filtroAtual == 'Todas') return true;
      if (_filtroAtual == 'Pendentes') return item.status == 'Pendente';
      if (_filtroAtual == 'Concluídas') return item.status == 'Concluído';
      if (_filtroAtual == 'Importantes') return item.importante;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold: Estrutura base da tela
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      body: Column(
        children: [
          // === BANNER SUPERIOR VERDE COM CABEÇALHO E BUSCA ===
          Container(
            padding: const EdgeInsets.only(top: 45, left: 20, right: 20, bottom: 22),
            decoration: const BoxDecoration(
              color: Color(0xFF1B5E20), // Verde institucional
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Linha de ações superiores
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Título da tela
                const Text(
                  'Atividades',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                // Subtítulo explicativo
                const Text(
                  'Acompanhe suas tarefas e mantenha seu progresso.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 16),

                // Campo de busca inserido no banner
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _buscaController,
                    onChanged: (valor) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Buscar atividades...',
                      hintStyle: TextStyle(color: Colors.black45, fontSize: 13),
                      prefixIcon: Icon(Icons.search, color: Colors.black54, size: 20),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // === FILTROS HORIZONTAIS (TODAS, PENDENTES, CONCLUÍDAS, IMPORTANTES) ===
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildFiltroChip('Todas'),
                _buildFiltroChip('Pendentes'),
                _buildFiltroChip('Concluídas'),
                _buildFiltroChip('Importantes'),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // === LISTA DE CARDS DE ATIVIDADES ===
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _atividadesFiltradas.length,
              itemBuilder: (context, index) {
                final atividade = _atividadesFiltradas[index];
                final isConcluida = atividade.status == 'Concluído';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 1,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        // Ícone do documento/tarefa
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.description_outlined,
                            color: Color(0xFF2E7D32),
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 14),

                        // Textos: Título da atividade e data do prazo
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                atividade.titulo,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                atividade.prazo,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Chip indicador de status (Pendente em vermelho, Concluído em verde)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: isConcluida
                                ? const Color(0xFFE8F5E9) // Fundo verde claro
                                : const Color(0xFFFFEBEE), // Fundo vermelho claro
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            atividade.status,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: isConcluida
                                  ? const Color(0xFF2E7D32) // Texto verde
                                  : const Color(0xFFE53935), // Texto vermelho
                            ),
                          ),
                        ),

                        const SizedBox(width: 6),

                        // Seta indicativa de navegação/detalhe
                        const Icon(
                          Icons.chevron_right,
                          color: Colors.black38,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para construir cada Chip de filtro
  Widget _buildFiltroChip(String rotulo) {
    final selecionado = _filtroAtual == rotulo;

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: InkWell(
        onTap: () {
          setState(() {
            _filtroAtual = rotulo;
          });
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: selecionado ? const Color(0xFF2E7D32) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selecionado ? const Color(0xFF2E7D32) : Colors.grey.shade300,
            ),
          ),
          child: Text(
            rotulo,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selecionado ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
