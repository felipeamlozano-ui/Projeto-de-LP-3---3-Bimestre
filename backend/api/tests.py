from django.test import TestCase
from django.urls import reverse
from django.contrib.auth.models import User
from rest_framework.test import APITestCase
from rest_framework import status
from .models import Curso, Atividade, Certificado, PerfilAluno

class ApiEndpointsTestCase(APITestCase):
    """
    Testes automatizados cobrindo todos os endpoints da API REST em Django
    """
    def setUp(self):
        # Criação de usuário e perfil de teste
        self.user = User.objects.create_user(username='alunoteste', password='password123', email='teste@if.edu.br')
        self.perfil = PerfilAluno.objects.create(
            usuario=self.user,
            nome_exibicao='Aluno IF Teste',
            matricula='2026LP3999',
            turma='H'
        )

        # Criação de cursos de teste
        self.curso = Curso.objects.create(
            titulo='Desenvolvimento Mobile',
            subtitulo='Kotlin e Android',
            progresso=0.60,
            icone_nome='android'
        )

        # Criação de atividade de teste
        self.atividade = Atividade.objects.create(
            titulo='Projeto Flutter',
            prazo='Prazo: 22/08',
            status='Pendente',
            importante=True
        )

        # Criação de certificado de teste
        self.certificado = Certificado.objects.create(
            titulo='Certificado Flutter Básico',
            carga_horaria=40
        )

    def test_dashboard_endpoint(self):
        """Valida se o dashboard retorna as métricas da Tela 1 (Início)"""
        url = reverse('api-dashboard')
        response = self.client.get(url)
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertIn('saudacao', response.data)
        self.assertIn('cards', response.data)
        self.assertEqual(response.data['cards']['meus_cursos']['quantidade'], 1)

    def test_cursos_list_endpoint(self):
        """Valida listagem e busca de cursos da Tela 2 (Cursos)"""
        url = reverse('api-cursos')
        response = self.client.get(url)
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(len(response.data), 1)
        self.assertEqual(response.data[0]['titulo'], 'Desenvolvimento Mobile')

        # Teste de busca
        response_busca = self.client.get(url, {'busca': 'Mobile'})
        self.assertEqual(len(response_busca.data), 1)

    def test_atividades_list_and_filter_endpoint(self):
        """Valida listagem e filtro de atividades da Tela 3 (Atividades)"""
        url = reverse('api-atividades')
        response = self.client.get(url, {'status': 'Pendente'})
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(len(response.data), 1)

    def test_atividade_toggle_endpoint(self):
        """Valida a alteração de status de atividade (Pendente <-> Concluído)"""
        url = reverse('api-atividade-toggle', kwargs={'pk': self.atividade.pk})
        response = self.client.patch(url)
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(response.data['status'], 'Concluído')

    def test_perfil_endpoint(self):
        """Valida retorno do perfil do aluno da Tela 4 (Perfil)"""
        url = reverse('api-perfil')
        response = self.client.get(url)
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(response.data['nome_exibicao'], 'Aluno IF Teste')

    def test_login_endpoint(self):
        """Valida o login da Tela 5 (Login)"""
        url = reverse('api-login')
        payload = {
            'usuario_ou_email': 'alunoteste',
            'senha': 'password123'
        }
        response = self.client.post(url, payload, format='json')
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(response.data['status'], 'sucesso')
