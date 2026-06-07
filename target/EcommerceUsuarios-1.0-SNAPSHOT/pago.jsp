<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String nombre = request.getParameter("nombre");
String telefono = request.getParameter("telefono");
String direccion = request.getParameter("direccion");
String ciudad = request.getParameter("ciudad");

session.setAttribute("nombreEntrega", nombre);
session.setAttribute("telefonoEntrega", telefono);
session.setAttribute("direccionEntrega", direccion);
session.setAttribute("ciudadEntrega", ciudad);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pago</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-header bg-success text-white">

            <h3>💳 Información de Pago</h3>

        </div>

        <div class="card-body">

            <form action="ConfirmarPago" method="post">

                <div class="mb-3">

                    <label>Número de Tarjeta</label>

                    <input type="text"
                           class="form-control"
                           maxlength="16"
                           required>

                </div>

                <div class="mb-3">

                    <label>Nombre del Titular</label>

                    <input type="text"
                           class="form-control"
                           required>

                </div>

                <div class="row">

                    <div class="col-md-6">

                        <label>Fecha de Vencimiento</label>

                        <input type="month"
                               class="form-control"
                               required>

                    </div>

                    <div class="col-md-6">

                        <label>CVV</label>

                        <input type="password"
                               maxlength="4"
                               class="form-control"
                               required>

                    </div>

                </div>

                <br>

                <button type="submit"
                        class="btn btn-success">

                    Procesar Pago

                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>
