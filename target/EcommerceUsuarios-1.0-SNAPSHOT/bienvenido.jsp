<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String usuario = (String) session.getAttribute("usuario");

if (usuario == null) {

    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bienvenido</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <span class="navbar-brand">
            Mi E-Commerce
        </span>

        <div>

            <a href="<%=request.getContextPath()%>/Productos"
               class="btn btn-primary">

                Ver Productos

            </a>

            <a href="<%=request.getContextPath()%>/cerrarSesion.jsp"
               class="btn btn-danger">

                Cerrar Sesión

            </a>

        </div>

    </div>

</nav>

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-body text-center">

            <h1>
                Bienvenido <%= usuario %>
            </h1>

            <hr>

            <p>
                Usuario:
                <strong>
                    <%= session.getAttribute("usuario") %>
                </strong>
            </p>

            <p>
                Usuario ID:
                <strong>
                    <%= session.getAttribute("usuarioId") %>
                </strong>
            </p>

            <p class="mt-3">
                Has iniciado sesión correctamente.
            </p>

            <a href="<%=request.getContextPath()%>/Productos"
               class="btn btn-success">

                Ir a la Tienda

            </a>
               
               <br><br>

            <a href="<%=request.getContextPath()%>/MisPedidos"
                 class="btn btn-warning">

                 📦 Mis Pedidos

            </a>

        </div>

    </div>

</div>

</body>
</html>

