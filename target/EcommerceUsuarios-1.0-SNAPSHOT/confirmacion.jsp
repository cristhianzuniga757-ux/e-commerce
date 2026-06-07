<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
Object pedido =
        session.getAttribute("numeroPedido");

System.out.println(
        "JSP numeroPedido = " + pedido
);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pago Exitoso</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body>

<div class="container mt-5">

    <div class="card shadow">

        <div class="card-body text-center">

            <div class="alert alert-success">

                <h2>
                    ✅ Pago procesado exitosamente
                </h2>

                <hr>

                <h4>

                    Pedido #<%= pedido %>

                </h4>

                <p>

                    Tu compra ha sido registrada correctamente.

                </p>

                <p>

                    Tiempo estimado de entrega:

                    <strong>
                        3 a 5 días hábiles
                    </strong>

                </p>

                <p>

                    Gracias por comprar en nuestra tienda.

                </p>

            </div>

            <div class="mt-4">

                <a href="<%=request.getContextPath()%>/Productos"
                   class="btn btn-primary">

                    Volver a la Tienda

                </a>

                <a href="<%=request.getContextPath()%>/bienvenido.jsp"
                   class="btn btn-secondary">

                    Inicio

                </a>

            </div>

        </div>

    </div>

</div>

</body>
</html>