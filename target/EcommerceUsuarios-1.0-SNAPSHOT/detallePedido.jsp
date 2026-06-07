<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.DetallePedido"%>

<%
Integer pedidoId =
        (Integer) request.getAttribute("pedidoId");

List<DetallePedido> detalle =
        (List<DetallePedido>)
        request.getAttribute("detalle");

double total = 0;
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Detalle Pedido</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body>

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-header bg-primary text-white">

            <h3>

                📦 Pedido #<%= pedidoId %>

            </h3>

        </div>

        <div class="card-body">

            <table class="table table-bordered">

                <thead class="table-dark">

                    <tr>

                        <th>Producto</th>
                        <th>Cantidad</th>
                        <th>Precio</th>
                        <th>Subtotal</th>

                    </tr>

                </thead>

                <tbody>

                <%

                    if (detalle != null) {

                        for (DetallePedido d : detalle) {

                            total += d.getSubtotal();

                %>

                <tr>

                    <td><%= d.getProducto() %></td>

                    <td><%= d.getCantidad() %></td>

                    <td>$<%= d.getPrecio() %></td>

                    <td>$<%= d.getSubtotal() %></td>

                </tr>

                <%

                        }

                    }

                %>

                </tbody>

            </table>

            <div class="alert alert-success">

                <h4>

                    Total del Pedido:
                    $<%= total %>

                </h4>

            </div>

            <a href="<%=request.getContextPath()%>/MisPedidos"
               class="btn btn-secondary">

                Volver

            </a>

        </div>

    </div>

</div>

</body>
</html>
