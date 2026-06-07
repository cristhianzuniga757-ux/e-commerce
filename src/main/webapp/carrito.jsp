<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="modelo.CarritoItem"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mi Carrito</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<div class="container mt-5">

    <h1 class="mb-4">
        🛒 Mi Carrito
    </h1>

    <table class="table table-hover align-middle">

        <thead class="table-dark">

            <tr>
                <th>Imagen</th>
                <th>Producto</th>
                <th>Precio</th>
                <th>Cantidad</th>
                <th>Subtotal</th>
                <th>Acción</th>
            </tr>

        </thead>

        <tbody>

        <%
            ArrayList<CarritoItem> carrito =
                    (ArrayList<CarritoItem>)
                    session.getAttribute("carrito");

            double total = 0;

            if (carrito != null) {

                for (CarritoItem item : carrito) {

                    total += item.getSubtotal();
        %>

        <tr>

            <td>

                <img src="<%=request.getContextPath()%>/imagenes/<%= item.getProducto().getImagen()%>"
                     width="80"
                     class="img-fluid">

            </td>

            <td>

                <%= item.getProducto().getNombre()%>

            </td>

            <td>

                $<%= item.getProducto().getPrecio()%>

            </td>

            <td>

                <a href="<%=request.getContextPath()%>/ActualizarCantidad?id=<%= item.getProducto().getId()%>&accion=restar"
                   class="btn btn-warning btn-sm">

                    ➖

                </a>

                <strong class="mx-2">

                    <%= item.getCantidad()%>

                </strong>

                <a href="<%=request.getContextPath()%>/ActualizarCantidad?id=<%= item.getProducto().getId()%>&accion=sumar"
                   class="btn btn-success btn-sm">

                    ➕

                </a>

            </td>

            <td>

                $<%= item.getSubtotal()%>

            </td>

            <td>

                <a href="<%=request.getContextPath()%>/EliminarCarrito?id=<%= item.getProducto().getId()%>"
                   class="btn btn-danger">

                    🗑️ Eliminar

                </a>

            </td>

        </tr>

        <%
                }
            }
        %>

        </tbody>

    </table>

    <div class="text-end">

        <h3>

            Total: $<%= total %>

        </h3>

    </div>

    <div class="mt-4">

        <a href="<%=request.getContextPath()%>/Productos"
           class="btn btn-primary">

            Seguir Comprando

        </a>

        <a href="<%=request.getContextPath()%>/direccion.jsp"
           class="btn btn-success">

            Proceder al Pago

        </a>

    </div>

</div>

</body>
</html>