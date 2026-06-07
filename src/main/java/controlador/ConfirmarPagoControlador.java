package controlador;

import dao.PedidoDAO;
import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import modelo.CarritoItem;
import modelo.Pedido;

@WebServlet("/ConfirmarPago")
public class ConfirmarPagoControlador extends HttpServlet {

    PedidoDAO dao = new PedidoDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession();

        Integer usuarioId =
                (Integer) sesion.getAttribute("usuarioId");

        if (usuarioId == null) {

            System.out.println("ERROR: usuarioId es null");

            response.sendRedirect("login.jsp");

            return;
        }

        String direccion =
                (String) sesion.getAttribute("direccionEntrega");

        String ciudad =
                (String) sesion.getAttribute("ciudadEntrega");

        String telefono =
                (String) sesion.getAttribute("telefonoEntrega");

        ArrayList<CarritoItem> carrito =
                (ArrayList<CarritoItem>)
                sesion.getAttribute("carrito");

        if (carrito == null || carrito.isEmpty()) {

            System.out.println("ERROR: carrito vacío");

            response.sendRedirect("carrito.jsp");

            return;
        }

        double total = 0;

        for (CarritoItem item : carrito) {

            total += item.getSubtotal();

        }

        Pedido pedido = new Pedido();

        pedido.setUsuarioId(usuarioId);
        pedido.setDireccion(direccion);
        pedido.setCiudad(ciudad);
        pedido.setTelefono(telefono);
        pedido.setTotal(total);

        int idPedido =
                dao.guardarPedido(pedido);

        System.out.println(
                "ID PEDIDO GENERADO = "
                + idPedido
        );

        for (CarritoItem item : carrito) {

            dao.guardarDetalle(
                    idPedido,
                    item.getProducto().getId(),
                    item.getCantidad(),
                    item.getProducto().getPrecio()
            );

        }

        sesion.setAttribute(
                "numeroPedido",
                idPedido
        );

        System.out.println(
                "SESSION numeroPedido = "
                + sesion.getAttribute("numeroPedido")
        );

        sesion.removeAttribute("carrito");

        response.sendRedirect(
                request.getContextPath()
                + "/confirmacion.jsp"
        );
    }
}