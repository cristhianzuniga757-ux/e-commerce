package controlador;

import dao.ProductoDAO;
import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import modelo.CarritoItem;
import modelo.Producto;

@WebServlet("/Carrito")
public class CarritoControlador extends HttpServlet {

    ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int idProducto =
                Integer.parseInt(
                        request.getParameter("idProducto"));

        Producto producto =
                dao.buscarPorId(idProducto);

        HttpSession sesion =
                request.getSession();

        ArrayList<CarritoItem> carrito =
                (ArrayList<CarritoItem>)
                        sesion.getAttribute("carrito");

        if (carrito == null) {

            carrito = new ArrayList<>();

        }

        boolean existe = false;

        for (CarritoItem item : carrito) {

            if (item.getProducto().getId()
                    == idProducto) {

                item.setCantidad(
                        item.getCantidad() + 1);

                existe = true;

                break;
            }
        }

        if (!existe) {

            carrito.add(
                    new CarritoItem(
                            producto,
                            1
                    )
            );

        }

        sesion.setAttribute(
                "carrito",
                carrito
        );

        response.sendRedirect(
                request.getContextPath()
                        + "/Productos"
        );
    }
}
