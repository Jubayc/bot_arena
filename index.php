<?php
session_start();

$notification = '';
$notificationType = '';
$adminError = '';
$launchOutput = '';
$resetOutput = '';
$rankingData = [];
$isAdmin = false;

// ── 1. Handle bot upload ───────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['submit'])) {
    if (isset($_POST['pseudo']) && isset($_FILES['header']) && isset($_FILES['source'])) {
        $pseudo = trim($_POST['pseudo']);

        if (empty($pseudo)) {
            $notification = "Le pseudo ne peut pas être vide.";
            $notificationType = 'error';
        } elseif (strlen($pseudo) < 3 || strlen($pseudo) > 20) {
            $notification = "Le pseudo doit contenir entre 3 et 20 caractères.";
            $notificationType = 'error';
        } elseif (!preg_match('/^[a-zA-Z0-9_\-]+$/', $pseudo)) {
            $notification = "Le pseudo ne peut contenir que des lettres, chiffres, - et _.";
            $notificationType = 'error';
        } else {
            $uploadsDir  = "./worker/uploads/";
            $pseudosFile = $uploadsDir . 'pseudos.txt';

            if (file_exists($pseudosFile)) {
                $pseudosExistants = file($pseudosFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
                if (in_array($pseudo, $pseudosExistants)) {
                    $notification = "Ce pseudo est déjà pris, veuillez en choisir un autre.";
                    $notificationType = 'error';
                }
            }

            if (empty($notification)) {
                $headerExt = pathinfo($_FILES['header']['name'], PATHINFO_EXTENSION);
                $sourceExt = pathinfo($_FILES['source']['name'], PATHINFO_EXTENSION);

                if ($headerExt !== 'h' || $sourceExt !== 'cpp') {
                    $notification = "Les fichiers doivent avoir les extensions .h et .cpp.";
                    $notificationType = 'error';
                } else {
                    $headerBasename = pathinfo($_FILES['header']['name'], PATHINFO_FILENAME);
                    $sourceBasename = pathinfo($_FILES['source']['name'], PATHINFO_FILENAME);

                    if ($headerBasename !== $sourceBasename) {
                        $notification = "Le nom du fichier header doit correspondre au nom du fichier source.";
                        $notificationType = 'error';
                    } else {
                        $botDir = "./worker/DISTRIBUTION/joueurs/uploadedbots/$pseudo/";

                        if (!is_dir($botDir)) {
                            mkdir($botDir, 0755, true);
                        }

                        $headerDest = $botDir . $headerBasename . '.h';
                        $sourceDest = $botDir . $sourceBasename . '.cpp';

                        $headerOk = move_uploaded_file($_FILES['header']['tmp_name'], $headerDest);
                        $sourceOk = move_uploaded_file($_FILES['source']['tmp_name'], $sourceDest);

                        if (!$headerOk || !$sourceOk) {
                            $notification = "Erreur lors de la sauvegarde des fichiers.";
                            $notificationType = 'error';
                        } else {
                            if (!is_dir($uploadsDir)) {
                                mkdir($uploadsDir, 0755, true);
                            }

                            file_put_contents($uploadsDir . 'uploads.txt', "$headerBasename.h\n", FILE_APPEND | LOCK_EX);
                            file_put_contents($pseudosFile, "$pseudo\n", FILE_APPEND | LOCK_EX);

                            $notification = "Fichiers soumis avec succès !";
                            $notificationType = 'success';
                        }
                    }
                }
            }
        }
    } else {
        $notification = "Erreur lors du téléchargement des fichiers.";
        $notificationType = 'error';
    }
}

// ── 2. Handle admin login && logout ────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['admin_login'])) {
    $adminId = trim($_POST['admin_id'] ?? '');
    $adminPw = trim($_POST['admin_pw'] ?? '');
    $credFile = './worker/admin.txt';

    if (file_exists($credFile)) {
        $line = trim(file_get_contents($credFile));
        list($storedId, $storedPw) = explode(':', $line, 2);
        if ($adminId === $storedId && $adminPw === $storedPw) {
            $_SESSION['admin'] = true;
        } else {
            $adminError = "Identifiants incorrects.";
        }
    } else {
        $adminError = "Fichier admin.txt introuvable sur le serveur.";
    }
}
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['deconnexion'])) {
    unset($_SESSION['admin']);
    header('Location: ' . $_SERVER['PHP_SELF']);
    exit;
}

// ── 3. Handle launch ───────────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['launch_arena'])) {
    if (!empty($_SESSION['admin'])) {
        $output = [];
        $returnVar = 0;
        chdir('./worker');
        exec('./run.sh 2>&1', $output, $returnVar);
        chdir('..');
        $launchOutput = "L'arène a été lancée.";
        if ($returnVar !== 0) {
            $launchOutput .= "\n[Code de retour: $returnVar]";
        }
    }
}

// ── 4. Handle reset ────────────────────────────────────────────────
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['reset_arena'])) {
    if (!empty($_SESSION['admin'])) {
        $output = [];
        $returnVar = 0;
        chdir('./worker');
        exec('./reset.sh 2>&1', $output, $returnVar);
        chdir('..');
        $resetOutput = implode("\n", $output);
        if ($returnVar !== 0) {
            $resetOutput .= "\n[Code de retour: $returnVar]";
        }
    }
}

$isAdmin = !empty($_SESSION['admin']);

// ── 5. Read ranking ────────────────────────────────────────────────
$rankFile = './worker/rankedResults.txt';
if (file_exists($rankFile)) {
    $lines = file($rankFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        if (preg_match('/^([A-Za-z0-9_]+)\s+(\d+)$/', $line, $m)) {
            $rankingData[] = ['bot' => $m[1], 'wins' => (int)$m[2]];
        }
    }
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bot Arena</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>

    <?php if (!empty($notification)): ?>
    <div id="popup" class="notification <?php echo $notificationType; ?>">
        <?php echo htmlspecialchars($notification); ?>
    </div>
    <?php endif; ?>

    <nav>
        <a href="index.php">Bot Arena</a>
    </nav>

    <main>
        <h1>Bot Arena</h1>
        <p>Bienvenue sur Bot Arena ! Soumettez votre bot, lancez l'arène et consultez le classement.</p>

        <!-- ── Upload Section ── -->
        <h2>Soumettre votre bot</h2>
        <form action="" enctype="multipart/form-data" method="post">
            <p>
                <label for="pseudo">Pseudo</label>
                <input type="text" id="pseudo" name="pseudo" required>
            </p>
            <p>
                <label for="header">Fichier header</label>
                <input type="file" id="header" name="header" accept=".h" required>
            </p>
            <p>
                <label for="source">Fichier source</label>
                <input type="file" id="source" name="source" accept=".cpp" required>
            </p>
            <p>
                <input type="submit" value="Soumettre" name="submit">
            </p>
        </form>

        <!-- ── Launch Section ── -->
        <section class="launch-box">
            <h2>Lancer l'arène</h2>

            <?php if (!$isAdmin): ?>
    <form action="" method="post">
        <p>
            <label for="admin_id">Identifiant</label>
            <input type="text" id="admin_id" name="admin_id" required>
        </p>
        <p>
            <label for="admin_pw">Mot de passe</label>
            <input type="password" id="admin_pw" name="admin_pw" required>
        </p>
        <?php if ($adminError): ?>
            <p class="error-text"><?php echo htmlspecialchars($adminError); ?></p>
        <?php endif; ?>
        <p>
            <input type="submit" value="Connexion" name="admin_login">
        </p>
    </form>
<?php else: ?>
    <form action="" method="post">
        <div class="admin-header">
            <p class="admin-info">Connecté en tant qu'administrateur.</p>
            <button type="submit" name="deconnexion" class="btn-logout">Déconnexion</button>
        </div>
        <div class="button-row">
            <input type="submit" value="↺ Réinitialiser" name="reset_arena" class="btn-reset">
            <input type="submit" value="▶ Lancer l'arène" name="launch_arena" class="btn-launch">
        </div>
    </form>
    <?php if ($launchOutput): ?>
        <pre class="launch-output"><?php echo htmlspecialchars($launchOutput); ?></pre>
    <?php endif; ?>
    <?php if ($resetOutput): ?>
        <pre class="launch-output reset-output"><?php echo htmlspecialchars($resetOutput); ?></pre>
    <?php endif; ?>
<?php endif; ?>
        </section>

        <!-- ── Ranking Section ── -->
        <section class="ranking-box">
            <h2>Classement</h2>
            <?php if (empty($rankingData)): ?>
                <p class="empty-ranking">Aucun résultat disponible. Lancez l'arène pour générer le classement.</p>
            <?php else: ?>
                <table>
                    <thead>
                        <tr>
                            <th>Bot</th>
                            <th>Victoires</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($rankingData as $row): ?>
                        <tr>
                            <td><?php echo htmlspecialchars($row['bot']); ?></td>
                            <td><?php echo $row['wins']; ?></td>
                        </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            <?php endif; ?>
        </section>
    </main>

    <script>
        const popup = document.getElementById('popup');
        if (popup) {
            requestAnimationFrame(() => popup.classList.add('show'));
            setTimeout(() => {
                popup.classList.remove('show');
                setTimeout(() => popup.remove(), 400);
            }, 4000);
        }
    </script>

</body>
</html>