<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-4">

                <div class="card">

                    <div class="card-header text-center">
                        <h3>Crear Cuenta</h3>
                    </div>

                    <div class="card-body">

                        <form action="Validar" method="POST">

                            <div class="mb-3">
                                <label>Usuario</label>
                                <input type="text" name="txtUsuario" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label>Correo</label>
                                <input type="email" name="txtCorreo" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label>Contraseña</label>
                                <input type="password" name="txtPassword" class="form-control" required>
                            </div>

                            <button type="submit" name="accion" value="Registrar" class="btn btn-primary w-100">
                                Registrarse
                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </div>

    </div>

</body>
</html>