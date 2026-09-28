# Projeto de LP 3 - 3º Bimestre: Avaliação Bimestral

**Instituto Federal de Educação, Ciência e Tecnologia do Sul de Minas Gerais - Câmpus Muzambinho**  
**Curso Técnico em Informática Integrado ao Ensino Médio**  
**Turma:** H  
**Disciplina:** Linguagem de Programação III (LP3)  
**Atividade:** 1. Estruturando elementos numa interface  

---

## 📱 Sobre o Projeto

Este aplicativo foi desenvolvido em **Flutter** utilizando a linguagem **Dart** para a atividade prática bimestral. Ele implementa todas as 5 telas apresentadas no modelo da avaliação:

1. **Tela 1: Início (Home/Dashboard)** — Saudação institucional, banner verde superior com cantos arredondados e cartões de acesso rápido (*Meus Cursos*, *Atividades* e *Certificados*).
2. **Tela 2: Cursos** — Lista de cursos com barra de pesquisa dinâmica, indicador de progresso linear (`LinearProgressIndicator`), porcentagens e ícones de tecnologia.
3. **Tela 3: Atividades** — Banner superior de tarefas, campo de busca, filtros horizontais por categoria (*Todas*, *Pendentes*, *Concluídas*, *Importantes*) e lista de tarefas com chips coloridos de status.
4. **Tela 4: Perfil** — Cabeçalho com avatar em ícone nativo (`Icons.account_circle`), identificação do aluno, opções de dados pessoais, certificados, configurações e opção de logout.
5. **Tela 5: Login** — Tela inicial de autenticação com logo institucional construído nativamente com ícones e cores, campos de texto estilizados com bordas arredondadas, botão de visualização de senha, checkbox "Lembrar-me", botão de ação principal "ENTRAR", opções de login social e link de criação de conta.

> **Observação Pedagógica Atendida:** Em conformidade com o enunciado da prova (*"como imagem não foi um elemento abordado durante as aulas, então substitua por ícones"*), todos os elementos visuais foram construídos estritamente com ícones e formas nativas do Flutter (`Icon`, `Container`, `CircleAvatar`).

---

## 📂 Estrutura de Arquivos

```
lib/
├── main.dart                          # Inicialização do app, tema institucional e rotas
└── screens/
    ├── login_screen.dart              # Tela de Login (Template 5)
    ├── main_navigation_screen.dart    # Gerenciador do BottomNavigationBar
    ├── home_screen.dart               # Tela Inicial / Dashboard (Template 1)
    ├── courses_screen.dart            # Tela de Cursos com progresso (Template 2)
    ├── activities_screen.dart         # Tela de Atividades e filtros (Template 3)
    └── profile_screen.dart            # Tela de Perfil e opções de conta (Template 4)
```

Cada arquivo contém comentários explicativos detalhados em português sobre o funcionamento e o papel de cada widget na árvore de renderização.

---

## 📄 Relatório e Documentação da Atividade

Consulte o arquivo [`DOCUMENTACAO_ATIVIDADE.md`](./DOCUMENTACAO_ATIVIDADE.md) para conferir a tabela completa preenchida com:
- **Elementos da Interface:** Descrição de todos os widgets empregados.
- **Organização dos Elementos na Tela:** Árvore hierárquica e distribuição espacial dos componentes.

---

## 🚀 Como Executar o Projeto

```bash
# Obter dependências
flutter pub get

# Executar a aplicação
flutter run

# Executar a análise estática (código 100% limpo)
flutter analyze

# Executar testes unitários e de widget
flutter test
```
