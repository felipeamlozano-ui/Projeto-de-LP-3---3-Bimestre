"""
Roteamento principal de URLs do projeto core_backend.
Inclui o painel administrativo do Django e as rotas da API REST do aplicativo.
"""
from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    # Painel administrativo do Django
    path('admin/', admin.site.urls),

    # Endpoints da API REST para consumo pelo aplicativo Flutter
    path('api/', include('api.urls')),
]
