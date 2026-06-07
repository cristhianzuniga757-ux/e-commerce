package controlador;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import modelo.CarritoItem;

@WebServlet("/ActualizarCantidad")
public class ActualizarCantidadControlador extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idProducto =
                Integer.parseInt(
                        request.getParameter("id"));

        String accion =
                request.getParameter("accion");

        HttpSession sesion =
                request.getSession();

        ArrayList<CarritoItem> carrito =
                (ArrayList<CarritoItem>)
                sesion.getAttribute("carrito");

        if (carrito != null) {

            for (CarritoItem item : carrito) {

                if (item.getProducto().getId()
                        == idProducto) {

                    if ("sumar".equals(accion)) {

                        item.setCantidad(
                                item.getCantidad() + 1
                        );

                    }

                    if ("restar".equals(accion)) {

                        if (item.getCantidad() > 1) {

                            item.setCantidad(
                                    item.getCantidad() - 1
                            );

                        }

                    }

                    break;
                }
            }
        }

        response.sendRedirect(
                request.getContextPath()
                + "/carrito.jsp"
        );
    }
}
