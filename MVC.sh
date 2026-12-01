#!/bin/bash

NOM="$1"

if [ -z "$NOM" ]; then
  echo "Usage : ./creer-projet.sh nom-du-projet"
  exit 1
fi

if [ -d "$NOM" ]; then
  echo "Le dossier $NOM existe déjà."
  exit 1
fi

read -p "Nom de la base de données : " DB_NOM

mkdir -p "$NOM"/app/{Controllers,Models,Views,Helpers} "$NOM"/public

cat > "$NOM/app/Models/Database.php" << 'EOF'
<?php

declare(strict_types=1);

class Database
{
    private static ?Database $instance = null;
    private PDO $connexion;

    private function __construct()
    {
        $host = 'localhost';
        $port = 8889;
        $dbname = '__DB_NOM__';
        $user = 'root';
        $pass = 'root';
        $charset = 'utf8mb4';

        $dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=$charset";
        $this->connexion = new PDO($dsn, $user, $pass, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]);
    }

    public static function getInstance(): Database
    {
        if (self::$instance === null) {
            self::$instance = new self();
        }
        return self::$instance;
    }

    public function getConnexion(): PDO
    {
        return $this->connexion;
    }
}
EOF

cat > "$NOM/app/Helpers/Function.php" << 'EOF'
<?php

declare(strict_types=1);

function render(string $view, array $donnees = []): void
{
    extract($donnees);
    // Démarre la mise en mémoire tempon de sortie
    ob_start();

    // Inclut la vue
    require_once __DIR__ . '/../Views/' . $view . '.php';

    // Récupère le contenu mis en mémoire tempon et la nettoie
    $content = ob_get_clean();

    require __DIR__ . '/../Views/layout.php';
}
EOF

# Remplace le marqueur par le vrai nom (sur Mac, -i demande '')
sed -i '' "s/__DB_NOM__/$DB_NOM/" "$NOM/app/Models/Database.php"

osascript -e 'display notification "Ton projet est prêt !" with title "MVC" subtitle "Création terminée" sound name "Glass"'