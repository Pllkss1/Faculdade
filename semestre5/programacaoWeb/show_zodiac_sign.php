<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

include('layouts/header.php');
?>

<?php include('layouts/header.php'); ?>

<?php

$data_nascimento = $_POST['data_nascimento'] ?? null;
$signo_encontrado = null;

if ($data_nascimento) {

    $diaMesUser = date("d/m", strtotime($data_nascimento));

    $xml = simplexml_load_file("signos.xml");

    if ($xml) {

        foreach ($xml->signo as $signo) {

            $inicio = DateTime::createFromFormat('d/m', (string)$signo->dataInicio);
            $fim    = DateTime::createFromFormat('d/m', (string)$signo->dataFim);
            $user   = DateTime::createFromFormat('d/m', $diaMesUser);

            // Capricorn crosses year boundary
            if ($inicio > $fim) {
                if ($user >= $inicio || $user <= $fim) {
                    $signo_encontrado = $signo;
                    break;
                }
            } else {
                if ($user >= $inicio && $user <= $fim) {
                    $signo_encontrado = $signo;
                    break;
                }
            }
        }
    }
}

?>

<div class="container-fluid main-container mt-4 d-flex align-items-center justify-content-center" style="min-height: 80vh;">
    <div class="content-wrapper text-center p-5 bg-white rounded shadow" style="max-width: 500px;">

        <?php if ($signo_encontrado): ?>

            <h1 class="text-primary mb-4">
                Seu signo é: <?= $signo_encontrado->signoNome ?>
            </h1>

            <p class="text-muted mb-5">
                <?= $signo_encontrado->descricao ?>
            </p>

        <?php else: ?>

            <p class="text-danger mb-5">
                Data inválida ou signo não encontrado.
            </p>

        <?php endif; ?>

        <a href="index.php" class="btn btn-secondary">Voltar</a>

    </div>
</div>

</body>

</html>