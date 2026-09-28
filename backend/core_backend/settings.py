"""
Configurações do Django para o backend do Projeto LP3 - 3º Bimestre.
Instituto Federal do Sul de Minas Gerais - Câmpus Muzambinho
"""

from pathlib import Path

# Diretório base do projeto backend
BASE_DIR = Path(__file__).resolve().parent.parent

# Chave secreta de desenvolvimento
SECRET_KEY = 'django-insecure-lp3-bimestre-ifsuldeminas-muzambinho-key'

# Modo de depuração ativado para ambiente acadêmico/desenvolvimento
DEBUG = True

# Permite acesso local e de dispositivos em rede local (emulador / aparelho físico)
ALLOWED_HOSTS = ['*']

# Aplicações instaladas no projeto
INSTALLED_APPS = [
    # Apps nativos do Django
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',

    # Django REST Framework para criação de APIs RESTful
    'rest_framework',

    # CORS Headers para permitir requisições vindas do Flutter (Web, Android, Desktop)
    'corsheaders',

    # Nosso aplicativo com a lógica de negócio dos cursos, tarefas e autenticação
    'api',
]

# Middlewares de processamento de requisição
MIDDLEWARE = [
    'corsheaders.middleware.CorsMiddleware', # CORS no topo para gerenciar cabeçalhos HTTP
    'django.middleware.security.SecurityMiddleware',
    'django.contrib.sessions.middleware.SessionMiddleware',
    'django.middleware.common.CommonMiddleware',
    'django.middleware.csrf.CsrfViewMiddleware',
    'django.contrib.auth.middleware.AuthenticationMiddleware',
    'django.contrib.messages.middleware.MessageMiddleware',
    'django.middleware.clickjacking.XFrameOptionsMiddleware',
]

# Configuração de URLs raiz
ROOT_URLCONF = 'core_backend.urls'

TEMPLATES = [
    {
        'BACKEND': 'django.template.backends.django.DjangoTemplates',
        'DIRS': [],
        'APP_DIRS': True,
        'OPTIONS': {
            'context_processors': [
                'django.template.context_processors.request',
                'django.contrib.auth.context_processors.auth',
                'django.contrib.messages.context_processors.messages',
            ],
        },
    },
]

WSGI_APPLICATION = 'core_backend.wsgi.application'

# Banco de dados SQLite padrão (prático, nativo e sem dependência de instalação externa)
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.sqlite3',
        'NAME': BASE_DIR / 'db.sqlite3',
    }
}

# Validações de senha
AUTH_PASSWORD_VALIDATORS = [
    {
        'NAME': 'django.contrib.auth.password_validation.UserAttributeSimilarityValidator',
    },
    {
        'NAME': 'django.contrib.auth.password_validation.MinimumLengthValidator',
    },
]

# Configurações de localização para o Brasil
LANGUAGE_CODE = 'pt-br'
TIME_ZONE = 'America/Sao_Paulo'
USE_I18N = True
USE_TZ = True

# Arquivos estáticos
STATIC_URL = 'static/'
DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField'

# Libera requisições CORS para o frontend Flutter se comunicar sem restrições de origem
CORS_ALLOW_ALL_ORIGINS = True
CORS_ALLOW_CREDENTIALS = True

# Configurações básicas do Django REST Framework
REST_FRAMEWORK = {
    'DEFAULT_AUTHENTICATION_CLASSES': [
        'rest_framework.authentication.SessionAuthentication',
        'rest_framework.authentication.BasicAuthentication',
    ],
    'DEFAULT_PERMISSION_CLASSES': [
        'rest_framework.permissions.AllowAny',
    ],
}
