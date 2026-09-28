import 'package:flutter/material.dart';

// Modelo de dados simples e enxuto para representar um Curso
class CursoItem {
  final String titulo;
  final String subtitulo;
  final double progresso; // Valor de 0.0 a 1.0
  final IconData icone;

  const CursoItem({
    required this.titulo,
    required this.subtitulo,
    required this.progresso,
    required this.icone,
  });
}

// Tela 2: Cursos (Template 2)
// Exibe a lista de cursos com barra de pesquisa, barras de progresso linear e porcentagem
class CoursesScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;

  const CoursesScreen({super.key, this.onBackToHome});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  // Controlador da barra de pesquisa
  final TextEditingController _buscaController = TextEditingController();

  // Lista base de cursos conforme apresentado no modelo da atividade
  final List<CursoItem> _todosCursos = const [
    CursoItem(
      titulo: 'Desenvolvimento Mobile',
      subtitulo: 'Kotlin e Android',
      progresso: 0.60,
      icone: Icons.android,
    ),
    CursoItem(
      titulo: 'Flutter',
      subtitulo: 'Desenvolvimento Cross-Platform',
      progresso: 0.40,
      icone: Icons.flutter_dash,
    ),
    CursoItem(
      titulo: 'Java',
      subtitulo: 'Programação Orientada a Objetos',
      progresso: 0.30,
      icone: Icons.coffee,
    ),
    CursoItem(
      titulo: 'Python',
      subtitulo: 'Lógica e Programação',
      progresso: 0.20,
      icone: Icons.terminal,
    ),
  ];

  // Lista filtrada para pesquisa dinâmica
  late List<CursoItem> _cursosFiltrados;

  @override
  void initState() {
    super.initState();
    _cursosFiltrados = _todosCursos;
  }

  @override
  void dispose() {
    _buscaController.dispose();
    super.dispose();
  }

  // Filtra os cursos com base no texto digitado
  void _filtrarCursos(String query) {
    setState(() {
      if (query.isEmpty) {
        _cursosFiltrados = _todosCursos;
      } else {
        _cursosFiltrados = _todosCursos
            .where((curso) =>
                curso.titulo.toLowerCase().contains(query.toLowerCase()) ||
                curso.subtitulo.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold: Estrutura base da tela de cursos
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F8),
      // AppBar: Barra superior verde com título, botão voltar e notificações
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Volta para a aba de Início se o callback estiver definido
            if (widget.onBackToHome != null) {
              widget.onBackToHome!();
            } else if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Cursos',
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

      // Corpo da tela contendo a barra de pesquisa e a lista de cursos
      body: Column(
        children: [
          // === BARRA DE PESQUISA (CONTAINER E TEXTFIELD) ===
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: _buscaController,
                onChanged: _filtrarCursos,
                decoration: InputDecoration(
                  hintText: 'Buscar cursos...',
                  hintStyle: const TextStyle(color: Colors.black45, fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  suffixIcon: _buscaController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, color: Colors.black54, size: 20),
                          onPressed: () {
                            _buscaController.clear();
                            _filtrarCursos('');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),

          // === LISTA DE CARDS DE CURSOS (LISTVIEW.BUILDER) ===
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: _cursosFiltrados.length,
              itemBuilder: (context, index) {
                final curso = _cursosFiltrados[index];
                final porcentagemTexto = '${(curso.progresso * 100).toInt()}%';

                return Card(
                  margin: const EdgeInsets.only(bottom: 14.0),
                  color: Colors.white,
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Linha superior: Ícone do curso, Textos (Título e Subtítulo) e Seta
                        Row(
                          children: [
                            // Ícone do curso em container estilizado
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F5E9),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                curso.icone,
                                color: const Color(0xFF2E7D32),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Título e subtítulo do curso
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    curso.titulo,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    curso.subtitulo,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Ícone de seta indicando navegação
                            const Icon(
                              Icons.chevron_right,
                              color: Colors.black38,
                              size: 22,
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Linha inferior: Barra de progresso linear e texto de porcentagem
                        Row(
                          children: [
                            // LinearProgressIndicator: Exibe o progresso visual do curso
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: curso.progresso,
                                  backgroundColor: Colors.grey.shade200,
                                  valueColor: const AlwaysStoppedAnimation<Color>(
                                    Color(0xFF2E7D32),
                                  ),
                                  minHeight: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Texto indicando a porcentagem exata
                            Text(
                              porcentagemTexto,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.black54,
                              ),
                            ),
                          ],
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
}
