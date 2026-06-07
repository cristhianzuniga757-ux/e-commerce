<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dirección de Entrega</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-header bg-primary text-white">

            <h3>📦 Dirección de Entrega</h3>

        </div>

        <div class="card-body">

            <form action="pago.jsp" method="post">

                <div class="mb-3">

                    <label class="form-label">
                        Nombre Completo
                    </label>

                    <input type="text"
                           name="nombre"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">
                        Teléfono
                    </label>

                    <input type="text"
                           name="telefono"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">
                        Dirección
                    </label>

                    <textarea name="direccion"
                              class="form-control"
                              rows="3"
                              required></textarea>

                </div>

                <div class="mb-3">

                    <label class="form-label">
                        Ciudad
                    </label>

                    <input type="text"
                           name="ciudad"
                           class="form-control"
                           required>

                </div>

                <button type="submit"
                        class="btn btn-success">

                    Continuar al Pago

                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>