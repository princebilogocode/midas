<?php
declare(strict_types=1);

/**
 * MIDAS — Modèle de configuration. Copier en api/config/config.php et remplir.
 * NE JAMAIS versionner api/config/config.php (secrets). Il est git-ignoré.
 */
return [
    // --- Base de données (identifiants fournis par l'hébergeur) ---
    'db' => [
        'host'    => 'localhost',
        'name'    => 'REMPLACER_nom_base',
        'user'    => 'REMPLACER_utilisateur',
        'pass'    => 'REMPLACER_mot_de_passe',
        'charset' => 'utf8mb4',
    ],

    // --- Secret applicatif (générer une chaîne aléatoire longue) ---
    // Ex. (à exécuter une fois) : php -r "echo bin2hex(random_bytes(32));"
    'app_secret' => 'REMPLACER_par_une_chaine_aleatoire_64_hex',

    // --- Débogage (false en production) ---
    'debug' => false,

    // --- Origines autorisées (CORS / liens absolus / sitemap) ---
    'allowed_origins' => ['https://exemple.com'],

    // --- Emails ---
    'mail' => [
        'from'      => 'no-reply@exemple.com',
        'from_name' => 'NOM ENTREPRISE',
        'to_admin'  => 'contact@exemple.com',
        'transport' => 'mail', // 'mail' (natif) ou 'smtp'
        'smtp' => [
            'host' => '', 'port' => 587, 'user' => '', 'pass' => '', 'secure' => 'tls',
        ],
    ],

    // --- Uploads ---
    'uploads' => [
        'dir'          => __DIR__ . '/../uploads',
        'public_url'   => '/api/uploads',
        'max_bytes'    => 8000000,   // 8 Mo
        'webp_quality' => 82,
    ],

    // --- Limitation de débit (fenêtre en secondes → nb max) ---
    'rate_limits' => [
        'leads'    => ['window' => 3600, 'max' => 8],
        'login'    => ['window' => 900,  'max' => 10],
        'register' => ['window' => 3600, 'max' => 5],
        'comments' => ['window' => 3600, 'max' => 15],
        'messages' => ['window' => 300,  'max' => 30],
    ],
];
