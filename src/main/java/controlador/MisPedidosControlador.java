package controlador;

import dao.PedidoDAO;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/MisPedidos")
public class MisPedidosControlador extends HttpServlet {

    PedidoDAO dao = new PedidoDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion =
                request.getSession();

        Integer usuarioId =
                (Integer) sesion.getAttribute("usuarioId");

        if (usuarioId == null) {

            response.sendRedirect("login.jsp");

            return;

        }

        request.setAttribute(
                "pedidos",
                dao.listarPorUsuario(usuarioId)
        );

        request.getRequestDispatcher(
                "misPedidos.jsp"
        ).forward(request, response);

    }
}