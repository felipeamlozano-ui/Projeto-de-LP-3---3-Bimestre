from django.contrib import admin
from .models import Curso, Atividade, Certificado, PerfilAluno

# Configuração do modelo Curso no Django Admin
@admin.register(Curso)
class CursoAdmin(admin.ModelAdmin):
    list_display = ('titulo', 'subtitulo', 'progresso_formatado', 'ativo', 'criado_em')
    list_filter = ('ativo',)
    search_fields = ('titulo', 'subtitulo')

    def progresso_formatado(self, obj):
        return f"{int(obj.progresso * 100)}%"
    progresso_formatado.short_description = "Progresso"


# Configuração do modelo Atividade no Django Admin
@admin.register(Atividade)
class AtividadeAdmin(admin.ModelAdmin):
    list_display = ('titulo', 'prazo', 'status', 'importante', 'criado_em')
    list_filter = ('status', 'importante')
    search_fields = ('titulo', 'prazo')


# Configuração do modelo Certificado no Django Admin
@admin.register(Certificado)
class CertificadoAdmin(admin.ModelAdmin):
    list_display = ('titulo', 'instituicao', 'carga_horaria', 'data_emissao')
    search_fields = ('titulo', 'instituicao')


# Configuração do Perfil de Aluno no Django Admin
@admin.register(PerfilAluno)
class PerfilAlunoAdmin(admin.ModelAdmin):
    list_display = ('nome_exibicao', 'matricula', 'curso', 'turma', 'usuario')
    search_fields = ('nome_exibicao', 'matricula')
