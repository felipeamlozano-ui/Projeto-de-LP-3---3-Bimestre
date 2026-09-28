# Projeto de LP 3 - 3º Bimestre: Avaliação Bimestral Full-Stack

**Instituto Federal de Educação, Ciência e Tecnologia do Sul de Minas Gerais - Câmpus Muzambinho**  
**Curso Técnico em Informática Integrado ao Ensino Médio**  
**Turma:** H  
**Disciplina:** Linguagem de Programação III (LP3)  
**Atividade:** 1. Estruturando elementos numa interface (Flutter) + Backend REST (Django/Python)  

---

## 📱 1. Frontend Mobile (Flutter / Dart)

O aplicativo foi desenvolvido em **Flutter** utilizando **Dart**, implementando com fidelidade as 5 telas apresentadas no modelo da avaliação:

1. **Tela 1: Início (Home/Dashboard)** — Saudação institucional, banner verde superior com cantos arredondados e cartões de acesso rápido (*Meus Cursos*, *Atividades* e *Certificados*).
2. **Tela 2: Cursos** — Lista de cursos com barra de pesquisa dinâmica, indicador de progresso linear (`LinearProgressIndicator`), porcentagens e ícones de tecnologia.
3. **Tela 3: Atividades** — Banner superior de tarefas, campo de busca, filtros horizontais por categoria (*Todas*, *Pendentes*, *Concluídas*, *Importantes*) e lista de tarefas com chips coloridos de status.
4. **Tela 4: Perfil** — Cabeçalho com avatar em ícone nativo (`Icons.account_circle`), identificação do aluno, opções de dados pessoais, certificados, configurações e opção de logout.
5. **Tela 5: Login** — Tela inicial de autenticação com logo institucional construído nativamente com ícones e cores, campos de texto estilizados com bordas arredondadas, botão de visualização de senha, checkbox "Lembrar-me", botão de ação principal "ENTRAR", opções de login social e link de criação de conta.

> **Observação Pedagógica Atendida:** Em conformidade com o enunciado da prova (*"como imagem não foi um elemento abordado durante as aulas, então substitua por ícones"*), todos os elementos visuais foram construídos estritamente com ícones e formas nativas do Flutter (`Icon`, `Container`, `CircleAvatar`).

---

## 🐍 2. Backend REST (Django / Python)

O backend foi estruturado em **Django** e **Django REST Framework (DRF)** no diretório [`backend/`](./backend/):

- **Modelos:** `Curso`, `Atividade`, `Certificado` e `PerfilAluno` (conectado ao `User` nativo).
- **Serializers:** Conversão transparente para JSON com cálculos de porcentagem e status.
- **Endpoints RESTful:**
  - `GET /api/dashboard/` — Métricas consolidadas para a Tela 1.
  - `GET /api/cursos/` — Lista de cursos com busca dinâmica para a Tela 2.
  - `GET /api/atividades/` e `PATCH /api/atividades/<id>/toggle/` — Listagem, filtros e alternância de status para a Tela 3.
  - `GET /api/perfil/` — Dados do estudante para a Tela 4.
  - `POST /api/login/` e `POST /api/registro/` — Autenticação para a Tela 5.
- **Comando de Carga Inicial:** `python manage.py popular_banco` para preencher o banco com todos os dados exatos do protótipo da prova.
- **Segurança e CORS:** Configurado com `django-cors-headers` para permitir integração total com o Flutter.
- **Testes Automatizados:** Test suite em `api/tests.py` com 100% de sucesso.

---

## 📂 Estrutura Geral do Projeto

```
projeto_lp3/
├── backend/                           # Backend Django em Python
│   ├── manage.py
│   ├── requirements.txt
│   ├── core_backend/                  # Configurações do projeto Django (settings, urls)
│   └── api/                           # Aplicação com models, views, serializers, urls e tests
│       ├── models.py
│       ├── views.py
│       ├── serializers.py
│       ├── urls.py
│       ├── tests.py
│       └── management/commands/       # Comando popular_banco
├── lib/                               # Frontend Flutter em Dart
│   ├── main.dart                      # Configuração do app, temas e rotas
│   ├── services/
│   │   └── api_service.dart           # Integração HTTP com o backend Django (com fallback seguro)
│   └── screens/
│       ├── login_screen.dart          # Tela de Login (Template 5)
│       ├── main_navigation_screen.dart# Gerenciador do BottomNavigationBar
│       ├── home_screen.dart           # Tela Inicial / Dashboard (Template 1)
│       ├── courses_screen.dart        # Tela de Cursos com progresso (Template 2)
│       ├── activities_screen.dart     # Tela de Atividades e filtros (Template 3)
│       └── profile_screen.dart        # Tela de Perfil e opções de conta (Template 4)
├── test/
│   └── widget_test.dart               # Testes de interface automatizados do Flutter
└── DOCUMENTACAO_ATIVIDADE.md          # Tabela da avaliação bimestral preenchida na íntegra
```

---

## 🚀 Como Executar

### 1. Executando o Backend Django
```bash
cd backend
pip install -r requirements.txt
python manage.py migrate
python manage.py popular_banco
python manage.py runserver
```
O servidor estará disponível em `http://127.0.0.1:8000/`.

### 2. Executando o Frontend Flutter
```bash
flutter pub get
flutter run
```

### 3. Rodando os Testes Automatizados
```bash
# Testes do Flutter (Interface)
flutter test

# Análise estática do código Dart (0 erros)
flutter analyze

# Testes do Django (Backend)
cd backend
python manage.py test
```
