from rest_framework import serializers
from django.contrib.auth.models import User
from .models import Curso, Atividade, Certificado, PerfilAluno

# Serializador para o modelo Curso
class CursoSerializer(serializers.ModelSerializer):
    # Campo calculado para retornar a porcentagem inteira (ex: 60)
    porcentagem = serializers.SerializerMethodField()

    class Meta:
        model = Curso
        fields = ['id', 'titulo', 'subtitulo', 'progresso', 'porcentagem', 'icone_nome', 'ativo']

    def get_porcentagem(self, obj):
        return int(obj.progresso * 100)


# Serializador para o modelo Atividade
class AtividadeSerializer(serializers.ModelSerializer):
    class Meta:
        model = Atividade
        fields = ['id', 'titulo', 'prazo', 'status', 'importante', 'criado_em']


# Serializador para o modelo Certificado
class CertificadoSerializer(serializers.ModelSerializer):
    class Meta:
        model = Certificado
        fields = ['id', 'titulo', 'instituicao', 'carga_horaria', 'data_emissao']


# Serializador para os dados do Aluno / Perfil
class PerfilAlunoSerializer(serializers.ModelSerializer):
    username = serializers.CharField(source='usuario.username', read_only=True)
    email = serializers.EmailField(source='usuario.email', read_only=True)

    class Meta:
        model = PerfilAluno
        fields = ['id', 'username', 'email', 'nome_exibicao', 'matricula', 'curso', 'turma']


# Serializador de entrada para validação de Login
class LoginInputSerializer(serializers.Serializer):
    usuario_ou_email = serializers.CharField(required=True)
    senha = serializers.CharField(required=True, write_only=True)
    lembrar_me = serializers.BooleanField(required=False, default=False)
