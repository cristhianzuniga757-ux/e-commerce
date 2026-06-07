package controlador;

import dao.PedidoDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DetallePedido")
public class DetallePedidoControlador extends HttpServlet {

    PedidoDAO dao = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int pedidoId =
                Integer.parseInt(
                        request.getParameter("id")
                );

        request.setAttribute(
                "detalle",
                dao.obtenerDetallePedido(pedidoId)
        );

        request.setAttribute(
                "pedidoId",
                pedidoId
        );

        request.getRequestDispatcher(
                "detallePedido.jsp"
        ).forward(request, response);
    }
}