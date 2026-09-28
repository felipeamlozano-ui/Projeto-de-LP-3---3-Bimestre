from django.db import models
from django.contrib.auth.models import User

# Modelo representando os Cursos em andamento (Template 2 da prova)
class Curso(models.Model):
    # Título do curso (ex: 'Desenvolvimento Mobile', 'Flutter', etc.)
    titulo = models.CharField(max_length=150, verbose_name="Título do Curso")
    
    # Subtítulo ou tecnologias abordadas (ex: 'Kotlin e Android')
    subtitulo = models.CharField(max_length=200, verbose_name="Subtítulo / Tecnologia")
    
    # Progresso do curso em valor decimal de 0.00 a 1.00 (ex: 0.60 para 60%)
    progresso = models.FloatField(default=0.0, verbose_name="Progresso (0.0 a 1.0)")
    
    # Identificador do ícone correspondente no Flutter (ex: 'android', 'flutter', 'coffee', 'terminal')
    icone_nome = models.CharField(max_length=50, default='school', verbose_name="Nome do Ícone")
    
    # Indica se o curso está ativo na grade
    ativo = models.BooleanField(default=True, verbose_name="Ativo")
    
    # Data de criação do registro
    criado_em = models.DateTimeField(auto_now_add=True, verbose_name="Criado em")

    class Meta:
        verbose_name = "Curso"
        verbose_name_plural = "Cursos"
        ordering = ['-progresso']

    def __str__(self):
        return f"{self.titulo} ({int(self.progresso * 100)}%)"


# Modelo representando as Atividades e Tarefas escolares (Template 3 da prova)
class Atividade(models.Model):
    STATUS_CHOICES = [
        ('Pendente', 'Pendente'),
        ('Concluído', 'Concluído'),
    ]

    # Nome da atividade (ex: 'Exercício de Kotlin', 'Projeto Flutter')
    titulo = models.CharField(max_length=150, verbose_name="Título da Atividade")
    
    # Prazo de entrega formatado (ex: 'Prazo: 18/08')
    prazo = models.CharField(max_length=50, verbose_name="Prazo de Entrega")
    
    # Status atual da atividade: Pendente ou Concluído
    status = models.CharField(
        max_length=20, 
        choices=STATUS_CHOICES, 
        default='Pendente', 
        verbose_name="Status"
    )
    
    # Flag para classificar a atividade como Importante/Prioritária
    importante = models.BooleanField(default=False, verbose_name="É importante?")
    
    # Data de cadastro no sistema
    criado_em = models.DateTimeField(auto_now_add=True, verbose_name="Criado em")

    class Meta:
        verbose_name = "Atividade"
        verbose_name_plural = "Atividades"
        ordering = ['criado_em']

    def __str__(self):
        return f"{self.titulo} - {self.status}"


# Modelo representando os Certificados conquistados (Exibido na Home e Perfil)
class Certificado(models.Model):
    titulo = models.CharField(max_length=150, verbose_name="Título do Certificado")
    instituicao = models.CharField(max_length=150, default="IFSULDEMINAS - Câmpus Muzambinho", verbose_name="Instituição")
    carga_horaria = models.PositiveIntegerField(default=40, verbose_name="Carga Horária (horas)")
    data_emissao = models.DateField(auto_now_add=True, verbose_name="Data de Emissão")

    class Meta:
        verbose_name = "Certificado"
        verbose_name_plural = "Certificados"

    def __str__(self):
        return f"{self.titulo} ({self.carga_horaria}h)"


# Modelo de Perfil vinculado ao Usuário do Django (Template 4 da prova - Aluno IF)
class PerfilAluno(models.Model):
    usuario = models.OneToOneField(User, on_delete=models.CASCADE, related_name='perfil')
    nome_exibicao = models.CharField(max_length=100, default='Aluno IF', verbose_name="Nome de Exibição")
    matricula = models.CharField(max_length=30, default='2026LP3001', verbose_name="Matrícula")
    curso = models.CharField(max_length=100, default='Técnico em Informática', verbose_name="Curso")
    turma = models.CharField(max_length=10, default='H', verbose_name="Turma")

    def __str__(self):
        return f"{self.nome_exibicao} ({self.matricula})"
