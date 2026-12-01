**==========================================================**
# MAC

## Pour pouvoir utiliser le script n'importe où
### Créez le dossier et déplace le script dedans :
mkdir -p ~/bin
mv MVC.sh ~/bin/MVC
chmod +x ~/bin/MVC

### Ajoutez ~/bin au PATH. Sur Mac, le shell par défaut est Zsh, donc c'est dans ~/.zshrc :
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

### Utilisez-le de partout dans VS Code:
MVC nom-du-projet

## Si vous voulez l'ouvrir dans VS Code : 
### Installer code dans VSC 
1. Ouvre VS Code.
2. Appuie sur Cmd+Shift+P pour ouvrir la palette de commandes.
3. Tape shell command et choisis Shell Command: Install 'code' command in PATH.
4. Ferme puis rouvre ton terminal.

### Ouvrir le code :
code ~/bin/MVC

## Ouvrir le dossier dans Finder
open ~/bin (dans le terminal Mac pas celui de VSC)

**==========================================================**
# WINDOWS (Git Bash)

## Prérequis
Installer Git for Windows (git-scm.com). Il inclut **Git Bash**, un terminal qui comprend les scripts Bash.
Toutes les commandes ci-dessous sont à taper dans **Git Bash**, pas dans PowerShell ni cmd.

## Pour pouvoir utiliser le script n'importe où
### Créez le dossier et déplace le script dedans :
mkdir -p ~/bin
mv MVC.sh ~/bin/MVC
chmod +x ~/bin/MVC

### Ajoutez ~/bin au PATH. Dans Git Bash, c'est dans ~/.bashrc :
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

### Utilisez-le de partout dans VS Code:
MVC nom-du-projet

## Si vous voulez l'ouvrir dans VS Code :
### La commande code
Sur Windows, elle est installée avec VS Code si la case « Ajouter à PATH » est cochée dans l'installateur.
Vérifier avec : code --version
Sinon, relancer l'installateur de VS Code et cocher cette option, puis rouvrir le terminal.

### Ouvrir le code :
code ~/bin/MVC

## Ouvrir le dossier dans l'Explorateur de fichiers
explorer "$(cygpath -w ~/bin)" (dans Git Bash)
ou : start ~/bin

## Attention
- Dans VS Code, enregistrer MVC.sh avec les fins de ligne **LF** (clic sur CRLF en bas à droite), sinon erreur « $'\r': command not found ».
- Dans le script, remplacer les commandes Mac (open -a "Visual Studio Code", sed -i '') par code "$NOM" et sed -i (ou la version avec uname vue plus haut).