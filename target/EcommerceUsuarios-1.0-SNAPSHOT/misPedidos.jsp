<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.Pedido"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mis Pedidos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>

        body{
            background-color:#f5f5f5;
        }

        .card-pedidos{
            border:none;
            border-radius:15px;
        }

    </style>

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

                Tienda

            </a>

            <a href="<%=request.getContextPath()%>/bienvenido.jsp"
               class="btn btn-success">

                Inicio

            </a>

        </div>

    </div>

</nav>

<div class="container mt-5">

    <div class="card shadow card-pedidos">

        <div class="card-body">

            <h2 class="text-center mb-4">

                📦 Mis Pedidos

            </h2>

            <table class="table table-hover table-bordered">

                <thead class="table-dark">

                    <tr>

                        <th># Pedido</th>
                        <th>Ciudad</th>
                        <th>Dirección</th>
                        <th>Teléfono</th>
                        <th>Total</th>
                        <th>Acción</th>

                    </tr>

                </thead>

                <tbody>

                <%

                    List<Pedido> pedidos =
                            (List<Pedido>)
                            request.getAttribute("pedidos");

                    double totalGastado = 0;

                    if (pedidos != null) {

                        for (Pedido p : pedidos) {

                            totalGastado += p.getTotal();

                %>

                <tr>

                    <td>

                        <strong>

                            #<%= p.getId() %>

                        </strong>

                    </td>

                    <td>

                        <%= p.getCiudad() %>

                    </td>

                    <td>

                        <%= p.getDireccion() %>

                    </td>

                    <td>

                        <%= p.getTelefono() %>

                    </td>

                    <td>

                        $<%= p.getTotal() %>

                    </td>

                    <td>

                        <a href="<%=request.getContextPath()%>/DetallePedido?id=<%= p.getId() %>"
                           class="btn btn-primary btn-sm">

                            Ver Detalle

                        </a>

                    </td>

                </tr>

                <%

                        }

                    }

                %>

                </tbody>

            </table>

            <div class="alert alert-info mt-4">

                <strong>

                    Total gastado en la tienda:

                </strong>

                $<%= totalGastado %>

            </div>

        </div>

    </div>

</div>

</body>
</html>