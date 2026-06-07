<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.Producto"%>
<%@page import="modelo.CarritoItem"%>

<p>Usuario: <%= session.getAttribute("usuario") %></p>
<p>Usuario ID: <%= session.getAttribute("usuarioId") %></p>

<%
String mensaje =
        (String) session.getAttribute("mensajeCarrito");

int cantidadCarrito = 0;

ArrayList<CarritoItem> carrito =
        (ArrayList<CarritoItem>)
        session.getAttribute("carrito");

if (carrito != null) {

    for (CarritoItem item : carrito) {

        cantidadCarrito += item.getCantidad();

    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catálogo de Productos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        body{
            background-color:#f5f5f5;
        }

        .card-producto{
            height:100%;
            transition:0.3s;
            border:none;
        }

        .card-producto:hover{
            transform:translateY(-5px);
            box-shadow:0px 8px 20px rgba(0,0,0,0.15);
        }

        .imagen-producto{
            height:220px;
            width:100%;
            object-fit:contain;
            padding:15px;
            background:white;
        }

        .precio{
            font-size:1.4rem;
            font-weight:bold;
            color:#198754;
        }

        .stock{
            color:#6c757d;
        }

        .btn-carrito{
            width:100%;
        }

    </style>

</head>

<body>

<!-- TOAST -->

<div class="position-fixed top-0 end-0 p-3"
     style="z-index:9999;">

    <div id="toastCarrito"
         class="toast align-items-center text-bg-success border-0"
         role="alert">

        <div class="d-flex">

            <div class="toast-body">
                ✅ Producto agregado al carrito
            </div>

            <button type="button"
                    class="btn-close btn-close-white me-2 m-auto"
                    data-bs-dismiss="toast">
            </button>

        </div>

    </div>

</div>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <span class="navbar-brand">
            Mi E-Commerce
        </span>

        <div class="d-flex gap-2">

            <a href="<%=request.getContextPath()%>/bienvenido.jsp"
               class="btn btn-primary">
                Inicio
            </a>

            <a href="<%=request.getContextPath()%>/carrito.jsp"
               class="btn btn-warning position-relative">

                🛒 Carrito

                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">

                    <%= cantidadCarrito %>

                </span>

            </a>

            <a href="<%=request.getContextPath()%>/cerrarSesion.jsp"
               class="btn btn-danger">
                Cerrar Sesión
            </a>

        </div>

    </div>

</nav>

<!-- CONTENIDO -->

<div class="container mt-5">

    <h1 class="text-center mb-5">
        Catálogo de Productos
    </h1>

    <div class="row">

        <%
            List<Producto> lista =
                    (List<Producto>) request.getAttribute("productos");

            if (lista != null) {

                for (Producto p : lista) {
        %>

        <div class="col-md-4 mb-4">

            <div class="card card-producto shadow-sm">

                <img src="<%=request.getContextPath()%>/imagenes/<%= p.getImagen() %>"
                     class="imagen-producto"
                     alt="<%= p.getNombre() %>">

                <div class="card-body d-flex flex-column">

                    <h5 class="card-title">
                        <%= p.getNombre() %>
                    </h5>

                    <p class="card-text flex-grow-1">
                        <%= p.getDescripcion() %>
                    </p>

                    <div class="precio mb-2">
                        $<%= p.getPrecio() %>
                    </div>

                    <div class="stock mb-3">
                        Stock disponible:
                        <%= p.getStock() %>
                    </div>

                    <form action="<%=request.getContextPath()%>/Carrito"
                          method="post">

                        <input type="hidden"
                               name="idProducto"
                               value="<%= p.getId() %>">

                        <button type="submit"
                                class="btn btn-success btn-carrito">

                            Agregar al carrito

                        </button>

                    </form>

                </div>

            </div>

        </div>

        <%
                }
            }
        %>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

<%
if (mensaje != null) {
%>

<script>

document.addEventListener(
    "DOMContentLoaded",
    function() {

        const toastElement =
                document.getElementById("toastCarrito");

        const toast =
                new bootstrap.Toast(
                        toastElement,
                        {
                            delay: 2000
                        }
                );

        toast.show();

    }
);

</script>

<%
session.removeAttribute("mensajeCarrito");
}
%>

</body>
</html>