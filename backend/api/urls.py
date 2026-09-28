from django.urls import path
from .views import (
    DashboardView,
    CursoListView,
    AtividadeListView,
    AtividadeToggleStatusView,
    CertificadoListView,
    PerfilView,
    LoginView,
    RegistroView
)

# Definição das rotas REST da API
urlpatterns = [
    # Rota para a Tela 1 (Início/Dashboard)
    path('dashboard/', DashboardView.as_view(), name='api-dashboard'),

    # Rotas para a Tela 2 (Cursos)
    path('cursos/', CursoListView.as_view(), name='api-cursos'),

    # Rotas para a Tela 3 (Atividades)
    path('atividades/', AtividadeListView.as_view(), name='api-atividades'),
    path('atividades/<int:pk>/toggle/', AtividadeToggleStatusView.as_view(), name='api-atividade-toggle'),

    # Rota para Certificados
    path('certificados/', CertificadoListView.as_view(), name='api-certificados'),

    # Rota para a Tela 4 (Perfil)
    path('perfil/', PerfilView.as_view(), name='api-perfil'),

    # Rotas de Autenticação para a Tela 5 (Login e Registro)
    path('login/', LoginView.as_view(), name='api-login'),
    path('registro/', RegistroView.as_view(), name='api-registro'),
]
