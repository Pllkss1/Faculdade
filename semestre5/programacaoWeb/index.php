<?php include('layouts/header.php'); ?>

<div class="container-fluid main-container d-flex align-items-center justify-content-center" style="min-height: 100vh;">
    <div class="content-wrapper text-center p-5 bg-white rounded shadow" style="max-width: 400px;">

        <h1 class="title text-primary mb-3">Guia do Zodíaco</h1>
        <p class="subtitle text-muted mb-4">O mapa astral é como um manual de instruções do seu eu interior. Você já olhou o seu? Digite sua data de nascimento e veja o que os astros dizem!</p>

        <form method="POST" action="show_zodiac_sign.php">

            <div class="mb-3">
                <label for="data_nascimento" class="form-label">Digite sua Data de Nascimento</label>
                <input type="date" class="form-control" name="data_nascimento" required>
            </div>

            <button type="submit" class="btn btn-primary w-100">Descobrir</button>

        </form>

        <footer class="mt-4">
            <p class="text-muted">Desenvolvido por: Pedro Lucas Mariano Perroni</p>
        </footer>

    </div>
</div>

</body>

</html>
