# INSTITUTO FEDERAL DE EDUCAÇÃO, CIÊNCIA E TECNOLOGIA DO SUL DE MINAS GERAIS
## Câmpus Muzambinho — Curso Técnico em Informática Integrado ao Ensino Médio
### Disciplina: Linguagem de Programação III (LP3) — 3º Bimestre
**Atividade Bimestral: Estruturando elementos numa interface em Flutter**  
**Turma:** H  

---

## 1. Visão Geral do Projeto

Este projeto foi desenvolvido integralmente em **Flutter/Dart**, atendendo a todas as diretrizes propostas na atividade bimestral:
- **Código enxuto e bem comentado:** Cada arquivo e componente possui comentários elucidativos detalhando a função e a disposição dos widgets.
- **Utilização de ícones em vez de imagens:** Em estrita observância à orientação pedagógica (*"como imagem não foi um elemento abordado durante as aulas, então substitua por ícones"*), todas as identidades visuais, logos, avatares e marcadores foram construídos com widgets nativos (`Icon`, `Container`, `CircleAvatar`).
- **Implementação completa das telas da avaliação:** Foram implementadas todas as telas presentes no modelo (Login, Início/Dashboard, Cursos, Atividades e Perfil), com sistema funcional de navegação inferior (`BottomNavigationBar`) e controle de estado interativo.
- **Qualidade do código:** Código validado com `flutter analyze` (0 erros e 0 alertas) e testes automatizados com `flutter test` (100% de aprovação).

---

## 2. Tabelas de Estruturação das Telas

Abaixo estão detalhados os **Elementos da Interface (Widgets)** e a **Organização dos Elementos na Tela (Árvore Hierárquica)** para cada tela da atividade, no exato formato exigido pelo documento da avaliação.

---

### TELA 1: Início (Home / Dashboard)

| TEMPLATE DA TELA | ELEMENTOS DA INTERFACE (Widgets Utilizados) | ORGANIZAÇÃO DOS ELEMENTOS NA TELA (Estrutura e Hierarquia) |
| :--- | :--- | :--- |
| **Tela de Boas-Vindas e Acesso Rápido**<br><br>*(Banner verde superior "Olá, Dev!", saudação institucional e cards de resumo: Meus Cursos, Atividades e Certificados)* | • `Scaffold`: Estrutura base da tela e cor de fundo.<br>• `SingleChildScrollView`: Permite a rolagem suave do conteúdo verticalmente.<br>• `Container`: Cria o banner verde superior com cantos inferiores arredondados (`BorderRadius.only`).<br>• `Row`: Alinha horizontalmente os botões superiores de Menu e Notificação, e os ícones e textos nos cards.<br>• `Column`: Organiza verticalmente a saudação, subtítulo e a sequência de cards informativos.<br>• `IconButton`: Botões com ícones de Menu (`Icons.menu`) e Notificação (`Icons.notifications_none`).<br>• `Text`: Exibe os textos com formatação de cor, tamanho e espessura (`TextStyle`).<br>• `Card`: Elemento visual com bordas arredondadas e elevação suave para agrupar as opções de acesso rápido.<br>• `InkWell`: Fornece resposta tátil e visual ao toque (efeito *ripple*) para transição de abas.<br>• `Icon`: Ícones representativos (`Icons.menu_book`, `Icons.assignment_outlined`, `Icons.workspace_premium_outlined`).<br>• `Expanded`: Garante que o texto ocupe todo o espaço disponível restante na linha.<br>• `SizedBox`: Cria espaçamentos uniformes entre os elementos. | ```text<br>Scaffold<br> └── SingleChildScrollView<br>      └── Column<br>           ├── Container (Banner Verde Superior)<br>           │    └── Column<br>           │         ├── Row (Ações Topo)<br>           │         │    ├── IconButton (Menu)<br>           │         │    └── IconButton (Notificações)<br>           │         ├── SizedBox<br>           │         ├── Text ("Olá, Dev!")<br>           │         ├── SizedBox<br>           │         └── Text ("Pronto para aprender...")<br>           ├── SizedBox<br>           └── Padding (Conteúdo Principal)<br>                └── Column<br>                     ├── Card (Meus Cursos)<br>                     │    └── InkWell -> Padding<br>                     │         └── Row<br>                     │              ├── Container -> Icon (menu_book)<br>                     │              ├── SizedBox<br>                     │              └── Expanded -> Column<br>                     │                   ├── Text ("Meus Cursos")<br>                     │                   └── Text ("5 cursos em andamento")<br>                     ├── SizedBox<br>                     ├── Card (Atividades)<br>                     │    └── InkWell -> Padding<br>                     │         └── Row<br>                     │              ├── Container -> Icon (assignment)<br>                     │              ├── SizedBox<br>                     │              └── Expanded -> Column<br>                     │                   ├── Text ("Atividades")<br>                     │                   └── Text ("12 tarefas pendentes")<br>                     ├── SizedBox<br>                     └── Card (Certificados)<br>                          └── InkWell -> Padding<br>                               └── Row<br>                                    ├── Container -> Icon (workspace_premium)<br>                                    ├── SizedBox<br>                                    └── Expanded -> Column<br>                                         ├── Text ("Certificados")<br>                                         └── Text ("3 certificados conquistados")<br>``` |

---

### TELA 2: Cursos (Lista e Progresso)

| TEMPLATE DA TELA | ELEMENTOS DA INTERFACE (Widgets Utilizados) | ORGANIZAÇÃO DOS ELEMENTOS NA TELA (Estrutura e Hierarquia) |
| :--- | :--- | :--- |
| **Tela de Listagem de Cursos com Progresso**<br><br>*(Barra de busca, cartões com ícone de cada tecnologia, título, subtítulo, barra de progresso linear e porcentagem)* | • `Scaffold`: Estrutura padrão com AppBar e corpo.<br>• `AppBar`: Barra superior com cor institucional (`Color(0xFF1B5E20)`), título "Cursos", botão de retorno e notificações.<br>• `IconButton`: Botão de navegação voltar (`Icons.arrow_back`) e notificações.<br>• `TextField`: Campo interativo de busca com ícone de lupa e botão para limpar busca.<br>• `ListView.builder`: Constrói a lista dinâmica de cursos com alta performance.<br>• `Card`: Contêiner branco individual para cada curso com bordas arredondadas e sombra suave.<br>• `LinearProgressIndicator`: Barra nativa do Flutter que ilustra a porcentagem concluída de cada curso.<br>• `ClipRRect`: Aplica cantos arredondados na barra de progresso.<br>• `Row` e `Column`: Organização bidimensional de títulos, subtítulos, barras de progresso e textos de porcentagem.<br>• `Icon`: Ícones tecnológicos nativos (`Icons.android`, `Icons.flutter_dash`, `Icons.coffee`, `Icons.terminal`, `Icons.chevron_right`). | ```text<br>Scaffold<br> ├── AppBar<br> │    ├── leading: IconButton (arrow_back)<br> │    ├── title: Text ("Cursos")<br> │    └── actions: IconButton (notifications_none)<br> └── Column (body)<br>      ├── Padding -> Container (Barra de Busca)<br>      │    └── TextField<br>      │         ├── prefixIcon: Icon (search)<br>      │         └── suffixIcon: IconButton (close)<br>      └── Expanded<br>           └── ListView.builder (Itens de Cursos)<br>                └── Card<br>                     └── Padding<br>                          └── Column<br>                               ├── Row (Topo do Card)<br>                               │    ├── Container -> Icon (Tecnologia)<br>                               │    ├── SizedBox<br>                               │    ├── Expanded -> Column<br>                               │    │    ├── Text (Nome do Curso)<br>                               │    │    └── Text (Subtítulo/Tecnologia)<br>                               │    └── Icon (chevron_right)<br>                               ├── SizedBox<br>                               └── Row (Progresso)<br>                                    ├── Expanded -> ClipRRect<br>                                    │    └── LinearProgressIndicator<br>                                    ├── SizedBox<br>                                    └── Text ("% Concluído")<br>``` |

---

### TELA 3: Atividades (Tarefas e Status)

| TEMPLATE DA TELA | ELEMENTOS DA INTERFACE (Widgets Utilizados) | ORGANIZAÇÃO DOS ELEMENTOS NA TELA (Estrutura e Hierarquia) |
| :--- | :--- | :--- |
| **Tela de Gerenciamento de Atividades**<br><br>*(Banner superior com busca integrada, filtros horizontais por categoria e lista de cartões com datas e chips de status colorido)* | • `Scaffold`: Estrutura da tela com cor de fundo neutra.<br>• `Container`: Banner verde com cantos arredondados e caixa de busca integrada; chips de status coloridos.<br>• `ListView` (horizontal): Linha rolável contendo as opções de filtros (Todas, Pendentes, Concluídas, Importantes).<br>• `ListView.builder` (vertical): Lista eficiente de cartões com todas as atividades escolares.<br>• `Card`: Elemento isolador para cada tarefa individual.<br>• `TextField`: Campo para filtragem em tempo real das atividades.<br>• `InkWell`: Captura eventos de toque nos filtros com resposta visual.<br>• `Row` / `Column`: Alinhamento flexível de ícones de tarefa, títulos, prazos, chips de status e setas de navegação.<br>• `Text`: Estilização tipográfica de títulos e prazos com diferentes pesos e tonalidades.<br>• `Icon`: `Icons.description_outlined` para tarefas e `Icons.chevron_right`. | ```text<br>Scaffold<br> └── Column<br>      ├── Container (Banner Verde Superior)<br>      │    └── Column<br>      │         ├── Row (Menu e Notificações)<br>      │         ├── Text ("Atividades")<br>      │         ├── Text ("Acompanhe suas tarefas...")<br>      │         └── Container -> TextField ("Buscar atividades...")<br>      ├── SizedBox<br>      ├── SizedBox (Filtros Horizontais)<br>      │    └── ListView (horizontal)<br>      │         ├── Container / InkWell ("Todas")<br>      │         ├── Container / InkWell ("Pendentes")<br>      │         ├── Container / InkWell ("Concluídas")<br>      │         └── Container / InkWell ("Importantes")<br>      ├── SizedBox<br>      └── Expanded<br>           └── ListView.builder (Lista de Tarefas)<br>                └── Card<br>                     └── Padding<br>                          └── Row<br>                               ├── Container -> Icon (description_outlined)<br>                               ├── SizedBox<br>                               ├── Expanded -> Column<br>                               │    ├── Text (Título da Tarefa)<br>                               │    └── Text (Prazo: dd/mm)<br>                               ├── Container (Chip de Status: Pendente / Concluído)<br>                               │    └── Text (Status colorido)<br>                               ├── SizedBox<br>                               └── Icon (chevron_right)<br>``` |

---

### TELA 4: Perfil (Identificação e Configurações)

| TEMPLATE DA TELA | ELEMENTOS DA INTERFACE (Widgets Utilizados) | ORGANIZAÇÃO DOS ELEMENTOS NA TELA (Estrutura e Hierarquia) |
| :--- | :--- | :--- |
| **Tela de Perfil do Estudante**<br><br>*(AppBar verde, avatar do usuário em ícone, identificação "Aluno IF", lista de opções de conta e botão de logout)* | • `Scaffold`: Estrutura padrão com AppBar verde superior.<br>• `AppBar`: Barra de topo com seta voltar, título "Perfil" e ícone de notificações.<br>• `SingleChildScrollView`: Permite a visualização completa sem travamento em telas de menor porte.<br>• `Icon`: `Icons.account_circle` de grande porte (size 96) substituindo a foto do estudante em conformidade com as regras da atividade; ícones de menu (`person_outline`, `workspace_premium_outlined`, `settings_outlined`, `logout`).<br>• `ListTile`: Componente padrão do Flutter para linhas informativas estruturadas (ícone à esquerda, título central e seta à direita).<br>• `Card`: Envolve os ListTiles conferindo acabamento arredondado e borda suave.<br>• `Text`: Apresenta o nome do aluno e as legendas de configuração.<br>• `Column`: Alinha centralmente o avatar, nome e a lista de itens. | ```text<br>Scaffold<br> ├── AppBar<br> │    ├── leading: IconButton (arrow_back)<br> │    ├── title: Text ("Perfil")<br> │    └── actions: IconButton (notifications_none)<br> └── SingleChildScrollView (body)<br>      └── Column<br>           ├── SizedBox<br>           ├── Center (Avatar e Nome)<br>           │    └── Column<br>           │         ├── Icon (account_circle, size: 96)<br>           │         ├── SizedBox<br>           │         └── Text ("Aluno IF")<br>           ├── SizedBox<br>           └── Padding<br>                └── Column<br>                     ├── Card -> ListTile (Dados pessoais)<br>                     │    ├── leading: Icon (person_outline)<br>                     │    ├── title: Text ("Dados pessoais")<br>                     │    └── trailing: Icon (chevron_right)<br>                     ├── SizedBox<br>                     ├── Card -> ListTile (Certificados)<br>                     │    ├── leading: Icon (workspace_premium)<br>                     │    ├── title: Text ("Certificados")<br>                     │    └── trailing: Icon (chevron_right)<br>                     ├── SizedBox<br>                     ├── Card -> ListTile (Configurações)<br>                     │    ├── leading: Icon (settings)<br>                     │    ├── title: Text ("Configurações")<br>                     │    └── trailing: Icon (chevron_right)<br>                     ├── SizedBox<br>                     └── ListTile (Sair da Conta - Logout)<br>``` |

---

### TELA 5: Login (Bem-vindo(a)!)

| TEMPLATE DA TELA | ELEMENTOS DA INTERFACE (Widgets Utilizados) | ORGANIZAÇÃO DOS ELEMENTOS NA TELA (Estrutura e Hierarquia) |
| :--- | :--- | :--- |
| **Tela de Autenticação de Usuário**<br><br>*(Marca institucional IF desenhada com containers e texto, campos de usuário e senha, checkbox "Lembrar-me", botão "ENTRAR", botões sociais e link "Criar conta")* | • `Scaffold`: Estrutura com fundo branco limpo.<br>• `SafeArea`: Protege a área útil contra entalhes e barras do sistema operacional.<br>• `SingleChildScrollView`: Evita overflow de tela ao abrir o teclado virtual.<br>• `Container`: Utilizado para reproduzir a malha geométrica institucional do IF (círculo vermelho e quadrados verdes) e botões de login social.<br>• `TextField`: Campos de entrada de texto com `prefixIcon`, borda arredondada (`OutlineInputBorder`) e preenchimento cinza claro.<br>• `IconButton`: Alterna visibilidade da senha (`obscureText`) via `Icons.visibility_outlined`.<br>• `Checkbox`: Caixa de seleção para a funcionalidade "Lembrar-me".<br>• `ElevatedButton`: Botão principal largo em verde institucional ("ENTRAR") com elevação e cantos arredondados.<br>• `TextButton`: Links de texto rápidos ("Esqueceu a senha?" e "Criar uma conta").<br>• `Divider`: Linhas horizontais que delimitam o separador "ou continue com".<br>• `InkWell`: Botões circulares para opções sociais (Google e GitHub). | ```text<br>Scaffold<br> └── SafeArea<br>      └── SingleChildScrollView<br>           └── Column (crossAxisAlignment: stretch)<br>                ├── Center (Logotipo Institucional)<br>                │    └── Row<br>                │         ├── Column (Matriz de Containers Verde/Vermelho)<br>                │         └── Column (Textos "INSTITUTO FEDERAL Sul de Minas")<br>                ├── Text ("Bem-vindo(a)!")<br>                ├── Text ("Faça login para continuar")<br>                ├── TextField (Usuário ou e-mail)<br>                ├── TextField (Senha com botão de visibilidade)<br>                ├── Row (Lembrar-me & Esqueceu a Senha)<br>                │    ├── Row -> Checkbox + Text ("Lembrar-me")<br>                │    └── TextButton ("Esqueceu a senha?")<br>                ├── ElevatedButton ("ENTRAR")<br>                ├── Row (Divisor "ou continue com")<br>                │    ├── Expanded -> Divider<br>                │    ├── Text ("ou continue com")<br>                │    └── Expanded -> Divider<br>                ├── Row (Botões Sociais: Google & GitHub)<br>                │    ├── InkWell -> Container -> Icon (Google)<br>                │    └── InkWell -> Container -> Icon (GitHub)<br>                └── Center -> TextButton ("Criar uma conta")<br>``` |

---

### ESTRUTURA GERAL DE NAVEGAÇÃO: BottomNavigationBar

As 4 telas principais após o login são coordenadas pelo `MainNavigationScreen`:
```text
Scaffold
 ├── body: IndexedStack (preserva o estado individual de cada tela)
 │    ├── [0] HomeScreen (Tela 1 - Início)
 │    ├── [1] CoursesScreen (Tela 2 - Cursos)
 │    ├── [2] ActivitiesScreen (Tela 3 - Atividades)
 │    └── [3] ProfileScreen (Tela 4 - Perfil)
 └── bottomNavigationBar: BottomNavigationBar
      ├── Item 0: Início (Icons.home)
      ├── Item 1: Cursos (Icons.menu_book)
      ├── Item 2: Atividades (Icons.assignment)
      └── Item 3: Perfil (Icons.person)
```

---

## 3. Instruções para Execução

1. Certifique-se de possuir o Flutter instalado e configurado no ambiente (`flutter doctor`).
2. Para executar o projeto:
   ```bash
   flutter run
   ```
3. Para executar a análise estática do código (verificação de boas práticas e ausência de erros):
   ```bash
   flutter analyze
   ```
4. Para executar os testes de interface automatizados:
   ```bash
   flutter test
   ```
