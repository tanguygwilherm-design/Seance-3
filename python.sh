from pathlib import Path

# 1. Définition du dossier racine
base_path = Path("projet")

# 2. Liste des sous-dossiers à créer
folders = [
    base_path / "css",
    base_path / "js"
]

# 3. Liste des fichiers avec leurs chemins
files = [
    base_path / "index.html",
    base_path / "css/style.css",
    base_path / "js/script.js"
]

# --- Exécution ---

# Création des dossiers (le paramètre parents=True crée 'projet' s'il n'existe pas)
for folder in folders:
    folder.mkdir(parents=True, exist_ok=True)
    print(f"Dossier créé : {folder}")

# Création des fichiers vides
for file_path in files:
    file_path.touch()
    print(f"Fichier créé : {file_path}")

print("\nStructure de répertoires terminée !")
