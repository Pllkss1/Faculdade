<?php include('layouts/header.php'); ?>

<div class="container-fluid main-container d-flex align-items-center justify-content-center" style="min-height: 100vh;">
    <div class="content-wrapper text-center p-5 bg-white rounded shadow" style="max-width: 400px;">

        <h1 class="title text-primary mb-3">Além dos Signos</h1>
        <p class="subtitle text-muted mb-4">Vamos ver o que seu signo tem a revelar!</p>

        <form method="POST" action="show_zodiac_sign.php">

            <div class="mb-3">
                <label for="data_nascimento" class="form-label">Data de Nascimento</label>
                <input type="date" class="form-control" name="data_nascimento" required>
            </div>

            <button type="submit" class="btn btn-primary w-100">Enviar</button>

        </form>

        <footer class="mt-4">
            <p class="text-muted">Desenvolvido por: Seu nome</p>
        </footer>

    </div>
</div>

</body>

</html>