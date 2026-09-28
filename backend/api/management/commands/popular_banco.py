from django.core.management.base import BaseCommand
from django.contrib.auth.models import User
from api.models import Curso, Atividade, Certificado, PerfilAluno

class Command(BaseCommand):
    help = 'Popula o banco de dados SQLite com os dados iniciais do protótipo da atividade de LP3'

    def handle(self, *args, **options):
        self.stdout.write(self.style.NOTICE("Iniciando a carga de dados iniciais..."))

        # 1. Criação do superusuário e usuário aluno de teste
        user_aluno, criado = User.objects.get_or_create(
            username='aluno',
            defaults={'email': 'aluno@ifsuldeminas.edu.br'}
        )
        if criado:
            user_aluno.set_password('123456')
            user_aluno.save()
            PerfilAluno.objects.create(
                usuario=user_aluno,
                nome_exibicao='Aluno IF',
                matricula='2026LP3001',
                curso='Técnico em Informática',
                turma='H'
            )
            self.stdout.write(self.style.SUCCESS("[OK] Usuário 'aluno' criado (senha: 123456)."))

        # Superusuário admin
        if not User.objects.filter(username='admin').exists():
            User.objects.create_superuser('admin', 'admin@ifsuldeminas.edu.br', 'admin123')
            self.stdout.write(self.style.SUCCESS("[OK] Superusuário 'admin' criado (senha: admin123)."))

        # 2. Carga dos Cursos (Template 2)
        cursos_iniciais = [
            {"titulo": "Desenvolvimento Mobile", "subtitulo": "Kotlin e Android", "progresso": 0.60, "icone_nome": "android"},
            {"titulo": "Flutter", "subtitulo": "Desenvolvimento Cross-Platform", "progresso": 0.40, "icone_nome": "flutter"},
            {"titulo": "Java", "subtitulo": "Programação Orientada a Objetos", "progresso": 0.30, "icone_nome": "coffee"},
            {"titulo": "Python", "subtitulo": "Lógica e Programação", "progresso": 0.20, "icone_nome": "terminal"},
            {"titulo": "Banco de Dados", "subtitulo": "SQL e Modelagem Relacional", "progresso": 0.15, "icone_nome": "school"},
        ]

        for item in cursos_iniciais:
            Curso.objects.get_or_create(
                titulo=item["titulo"],
                defaults={
                    "subtitulo": item["subtitulo"],
                    "progresso": item["progresso"],
                    "icone_nome": item["icone_nome"],
                    "ativo": True,
                }
            )
        self.stdout.write(self.style.SUCCESS(f"[OK] {len(cursos_iniciais)} cursos carregados."))

        # 3. Carga das Atividades (Template 3)
        atividades_iniciais = [
            {"titulo": "Exercício de Kotlin", "prazo": "Prazo: 18/08", "status": "Pendente", "importante": False},
            {"titulo": "Projeto Flutter", "prazo": "Prazo: 22/08", "status": "Pendente", "importante": True},
            {"titulo": "Quiz - Componentes", "prazo": "Prazo: 25/08", "status": "Concluído", "importante": False},
            {"titulo": "Desenvolvimento Mobile", "prazo": "Prazo: 30/08", "status": "Pendente", "importante": False},
            {"titulo": "Lógica de Programação", "prazo": "Prazo: 05/09", "status": "Pendente", "importante": False},
            {"titulo": "Modelagem de Entidade e Relacionamento", "prazo": "Prazo: 08/09", "status": "Pendente", "importante": False},
            {"titulo": "Estudo de Caso - POO em Java", "prazo": "Prazo: 12/09", "status": "Pendente", "importante": True},
            {"titulo": "Interface Responsiva com Flutter", "prazo": "Prazo: 15/09", "status": "Pendente", "importante": False},
            {"titulo": "Estruturas de Repetição em Python", "prazo": "Prazo: 18/09", "status": "Pendente", "importante": False},
            {"titulo": "Arquitetura MVC com Django", "prazo": "Prazo: 20/09", "status": "Pendente", "importante": True},
            {"titulo": "Consumo de APIs REST no Flutter", "prazo": "Prazo: 24/09", "status": "Pendente", "importante": False},
            {"titulo": "Relatório Final de LP3", "prazo": "Prazo: 28/09", "status": "Pendente", "importante": True},
            {"titulo": "Configuração de Ambiente Flutter", "prazo": "Prazo: 10/08", "status": "Concluído", "importante": False},
        ]

        for item in atividades_iniciais:
            Atividade.objects.get_or_create(
                titulo=item["titulo"],
                defaults={
                    "prazo": item["prazo"],
                    "status": item["status"],
                    "importante": item["importante"]
                }
            )
        self.stdout.write(self.style.SUCCESS(f"[OK] {len(atividades_iniciais)} atividades carregadas."))

        # 4. Carga dos Certificados
        certificados_iniciais = [
            {"titulo": "Introdução ao Desenvolvimento Mobile", "instituicao": "IFSULDEMINAS - Muzambinho", "carga_horaria": 40},
            {"titulo": "Lógica de Programação com Dart", "instituicao": "IFSULDEMINAS - Muzambinho", "carga_horaria": 30},
            {"titulo": "Versionamento de Código com Git e GitHub", "instituicao": "IFSULDEMINAS - Muzambinho", "carga_horaria": 20},
        ]

        for item in certificados_iniciais:
            Certificado.objects.get_or_create(
                titulo=item["titulo"],
                defaults={
                    "instituicao": item["instituicao"],
                    "carga_horaria": item["carga_horaria"]
                }
            )
        self.stdout.write(self.style.SUCCESS(f"[OK] {len(certificados_iniciais)} certificados carregados."))
        self.stdout.write(self.style.SUCCESS("\n==> Banco de dados populado com sucesso!"))
