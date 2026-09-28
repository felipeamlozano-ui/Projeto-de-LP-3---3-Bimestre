# Backend Django - Projeto LP3 (3º Bimestre)

**Instituto Federal de Educação, Ciência e Tecnologia do Sul de Minas Gerais - Câmpus Muzambinho**  
**Curso Técnico em Informática Integrado ao Ensino Médio**  
**Disciplina:** Linguagem de Programação III  

---

## 🛠️ Tecnologias Utilizadas

- **Python 3.11+**
- **Django 5.2+**
- **Django REST Framework (DRF)**
- **django-cors-headers** (integração CORS com o Flutter)
- **SQLite3** (banco de dados nativo)

---

## 📋 Como Executar o Backend

1. **Instalar as dependências:**
   ```bash
   pip install -r requirements.txt
   ```

2. **Aplicar as migrações no banco de dados:**
   ```bash
   python manage.py migrate
   ```

3. **Popular o banco de dados com os dados do protótipo da prova:**
   ```bash
   python manage.py popular_banco
   ```

4. **Executar o servidor:**
   ```bash
   python manage.py runserver
   ```
   O servidor estará ativo em: `http://127.0.0.1:8000/`

---

## 🔑 Credenciais Pré-configuradas

- **Painel Administrativo (`/admin`):**
  - Usuário: `admin`
  - Senha: `admin123`
- **Acesso do Estudante (`/api/login/`):**
  - Usuário: `aluno`
  - Senha: `123456`

---

## 🌐 Endpoints da API REST

| Método | Endpoint | Descrição |
| :--- | :--- | :--- |
| `GET` | `/api/dashboard/` | Retorna métricas da **Tela 1 (Início)**: cursos em andamento, tarefas pendentes e certificados |
| `GET` | `/api/cursos/` | Lista cursos da **Tela 2 (Cursos)** com progresso linear. Suporta filtro `?busca=...` |
| `GET` | `/api/atividades/` | Lista tarefas da **Tela 3 (Atividades)**. Suporta filtros `?status=...`, `?busca=...` e `?importante=true` |
| `PATCH` | `/api/atividades/<id>/toggle/` | Alterna o status da atividade entre *Pendente* e *Concluído* |
| `GET` | `/api/certificados/` | Lista todos os certificados conquistados |
| `GET` | `/api/perfil/` | Retorna os dados do estudante para a **Tela 4 (Perfil)** |
| `POST` | `/api/login/` | Autentica o usuário na **Tela 5 (Login)** |
| `POST` | `/api/registro/` | Permite cadastro de novas contas de estudante |

---

## 🧪 Como Rodar os Testes Automatizados

```bash
python manage.py test
```
Todos os 6 testes cobrem os endpoints e validam integridade, códigos HTTP (200, 201, 400, 401, 404) e consistência dos dados.
