# Kitty · thème sombre

Fond transparent, curseur violet et invite Bash sur deux lignes. Fastfetch affiche les informations de ta machine à côté d’un dessin en caractères Braille.

## Installation sous Debian 13

Télécharge le dépôt et ouvre un terminal dans le dossier décompressé. Installe les dépendances avec cette commande.

```bash
sudo apt install kitty bash fastfetch fonts-dejavu-core
```

Pour sauvegarder ta configuration et installer le thème, exécute ce bloc depuis le dossier contenant kitty.conf.

```bash
(
  set -e
  mkdir -p "$HOME/.config"
  dest="$HOME/.config/kitty"
  if [ -e "$dest" ]; then
    backup=$(mktemp -d "$HOME/.config/kitty-backup.XXXXXX")
    mv "$dest" "$backup/kitty"
    echo "Sauvegarde dans $backup/kitty"
  fi
  mkdir "$dest"
  cp kitty.conf accueil.bash dessin.txt "$dest/"
)
```

Ouvre une nouvelle fenêtre Kitty. Le thème charge ton fichier ~/.bashrc s’il existe. Le dessin apparaît à partir de 104 colonnes. Le fond dépend de ton bureau et le flou dépend du gestionnaire de fenêtres.

## Raccourcis

- Ctrl + Maj + U augmente l’opacité.
- Ctrl + Maj + D diminue l’opacité.
- Ctrl + C copie la sélection ou interrompt la commande en cours.
- Ctrl + V colle le texte du presse-papiers.
