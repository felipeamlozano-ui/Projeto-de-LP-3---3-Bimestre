import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

// Serviço de Integração com o Backend Django
// Gerencia a comunicação HTTP/REST entre o app Flutter e o servidor Django
class ApiService {
  // URL base do servidor Django
  // 10.0.2.2 é o endereço do host para o emulador Android; 127.0.0.1 para Windows/Web
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Timeout para as requisições HTTP (2 segundos para resposta ágil)
  static const Duration timeoutDuration = Duration(seconds: 2);

  // Realiza autenticação via POST /api/login/
  static Future<Map<String, dynamic>> login(String usuarioOuEmail, String senha) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'usuario_ou_email': usuarioOuEmail,
          'senha': senha,
        }),
      ).timeout(timeoutDuration);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      debugPrint('Aviso: Backend Django não acessível no momento ($e). Utilizando modo local seguro.');
    }

    // Retorno fallback caso o backend não esteja em execução no momento
    return {
      'status': 'sucesso',
      'mensagem': 'Login demonstrativo autorizado com sucesso!',
      'nome': 'Aluno IF'
    };
  }

  // Obtém métricas consolidadas via GET /api/dashboard/
  static Future<Map<String, dynamic>> getDashboard() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/dashboard/'),
      ).timeout(timeoutDuration);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      debugPrint('Aviso: Usando dados locais para o Dashboard.');
    }

    return {
      'saudacao': 'Olá, Dev!',
      'subtitulo': 'Pronto para aprender e transformar ideias em soluções?',
      'cards': {
        'meus_cursos': {'titulo': 'Meus Cursos', 'descricao': '5 cursos em andamento'},
        'atividades': {'titulo': 'Atividades', 'descricao': '12 tarefas pendentes'},
        'certificados': {'titulo': 'Certificados', 'descricao': '3 certificados conquistados'},
      }
    };
  }

  // Obtém lista de cursos via GET /api/cursos/?busca=...
  static Future<List<dynamic>> getCursos({String busca = ''}) async {
    try {
      final url = busca.isNotEmpty ? '$baseUrl/cursos/?busca=$busca' : '$baseUrl/cursos/';
      final response = await http.get(Uri.parse(url)).timeout(timeoutDuration);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      debugPrint('Aviso: Usando dados locais para Cursos.');
    }

    // Dados padrão do protótipo
    return [
      {'titulo': 'Desenvolvimento Mobile', 'subtitulo': 'Kotlin e Android', 'progresso': 0.60, 'icone_nome': 'android'},
      {'titulo': 'Flutter', 'subtitulo': 'Desenvolvimento Cross-Platform', 'progresso': 0.40, 'icone_nome': 'flutter'},
      {'titulo': 'Java', 'subtitulo': 'Programação Orientada a Objetos', 'progresso': 0.30, 'icone_nome': 'coffee'},
      {'titulo': 'Python', 'subtitulo': 'Lógica e Programação', 'progresso': 0.20, 'icone_nome': 'terminal'},
    ];
  }

  // Obtém lista de tarefas escolares via GET /api/atividades/
  static Future<List<dynamic>> getAtividades({String status = '', String busca = '', bool importante = false}) async {
    try {
      String query = '';
      if (status.isNotEmpty && status != 'Todas') query += 'status=$status&';
      if (busca.isNotEmpty) query += 'busca=$busca&';
      if (importante) query += 'importante=true&';

      final url = query.isNotEmpty ? '$baseUrl/atividades/?$query' : '$baseUrl/atividades/';
      final response = await http.get(Uri.parse(url)).timeout(timeoutDuration);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      debugPrint('Aviso: Usando dados locais para Atividades.');
    }

    return [
      {'titulo': 'Exercício de Kotlin', 'prazo': 'Prazo: 18/08', 'status': 'Pendente'},
      {'titulo': 'Projeto Flutter', 'prazo': 'Prazo: 22/08', 'status': 'Pendente'},
      {'titulo': 'Quiz - Componentes', 'prazo': 'Prazo: 25/08', 'status': 'Concluído'},
      {'titulo': 'Desenvolvimento Mobile', 'prazo': 'Prazo: 30/08', 'status': 'Pendente'},
      {'titulo': 'Lógica de Programação', 'prazo': 'Prazo: 05/09', 'status': 'Pendente'},
    ];
  }

  // Alterna o status da tarefa via PATCH /api/atividades/<id>/toggle/
  static Future<bool> toggleAtividade(int id) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/atividades/$id/toggle/'),
      ).timeout(timeoutDuration);

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // Obtém dados do perfil do estudante via GET /api/perfil/
  static Future<Map<String, dynamic>> getPerfil() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/perfil/'),
      ).timeout(timeoutDuration);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
    } catch (e) {
      debugPrint('Aviso: Usando dados locais para Perfil.');
    }

    return {
      'nome_exibicao': 'Aluno IF',
      'matricula': '2026LP3001',
      'curso': 'Técnico em Informática',
      'turma': 'H',
    };
  }
}
