package controlador;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import modelo.CarritoItem;

@WebServlet("/EliminarCarrito")
public class EliminarCarritoControlador extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idProducto =
                Integer.parseInt(
                        request.getParameter("id"));

        HttpSession sesion =
                request.getSession();

        ArrayList<CarritoItem> carrito =
                (ArrayList<CarritoItem>)
                sesion.getAttribute("carrito");

        if (carrito != null) {

            carrito.removeIf(
                    item -> item.getProducto().getId()
                    == idProducto
            );

        }

        response.sendRedirect(
                request.getContextPath()
                + "/carrito.jsp"
        );
    }
}