# Utilisez une image Python officielle comme base
FROM python:3.9-slim

# Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Installer les dépendances système nécessaires
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    gnupg \
    unzip \
    chromium \
    chromium-driver \
    && rm -rf /var/lib/apt/lists/*

# Copier les fichiers de requirements (si ils existent)
COPY requirements.txt* ./

# Installer les dépendances Python
RUN pip install --no-cache-dir -r requirements.txt || echo "Aucun fichier requirements.txt trouvé"

# Copier tout le code source
COPY . .

# Créer un utilisateur non-root pour la sécurité
RUN useradd -m -u 1000 appuser && chown -R appuser:appuser /app
USER appuser

# Variables d'environnement pour Chrome/Chromium
ENV CHROME_BIN=/usr/bin/chromium
ENV CHROME_PATH=/usr/bin/chromium

# Exposer le port (ajustez selon vos besoins)
EXPOSE 8000

# Commande par défaut (ajustez selon votre point d'entrée)
CMD ["python", "basic_ai_agent.py"]