# TP 4 : CI/CD Pipeline avec Flask

Ce projet contient une application Flask avec des pipelines configurés pour **GitHub Actions** et **GitLab CI/CD**, ainsi que des outils pour le développement local.

## Prérequis
- Python 3.9+
- Docker (pour la construction d'images)
- Make

## Getting Started

1. **Cloner le projet** :
   ```bash
   git clone <votre-repo-url>
   cd TP_4
   ```

2. **Installer les dépendances** :
   ```bash
   make install
   ```

3. **Lancer l'application** :
   ```bash
   make run
   ```
   L'application sera accessible sur `http://localhost:5001`.

4. **Exécuter les tests** :
   ```bash
   make test
   ```

## Utilisation du Makefile
Le `Makefile` simplifie l'exécution des commandes courantes :
- `make install` : Installe les dépendances via `requirements.txt`.
- `make run` : Lance l'application Flask en local.
- `make test` : Exécute l'application en arrière-plan et lance les tests `pytest`.
- `make docker-build` : Construit l'image Docker en local.
- `make docker-run` : Lance l'image Docker construite.
- `make clean` : Arrête et supprime le conteneur local.

## Déploiement CI/CD
Le projet inclut deux fichiers de configuration CI/CD :
- **GitHub Actions** (`.github/workflows/ci-cd.yml`) : Vérification et lancement des tests.
- **GitLab CI/CD** (`.gitlab-ci.yml`) : Tests, construction d'image Docker, et déploiement via SSH.

> Note : Pour que le pipeline GitLab fonctionne, veillez à configurer les variables CI/CD (`SSH_HOST`, `SSH_USER`, `SSH_PASSWORD`, `CI_REGISTRY_USER`, `CI_REGISTRY_PASSWORD`) dans les paramètres de votre dépôt.
