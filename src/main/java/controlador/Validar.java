package controlador;

import dao.UsuarioDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import modelo.Usuario;

@WebServlet(name = "Validar", urlPatterns = {"/Validar"})
public class Validar extends HttpServlet {

    UsuarioDAO dao = new UsuarioDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion.equals("Registrar")) {

            String usuario = request.getParameter("txtUsuario");
            String correo = request.getParameter("txtCorreo");
            String password = request.getParameter("txtPassword");

            Usuario user = new Usuario();

            user.setUsuario(usuario);
            user.setCorreo(correo);
            user.setPassword(password);

            dao.registrar(user);

            response.sendRedirect("login.jsp?registro=ok");
        }

        if (accion.equals("Ingresar")) {

            String usuario = request.getParameter("txtUsuario");
            String password = request.getParameter("txtPassword");

            Usuario user = dao.validar(usuario, password);

            if (user.getUsuario() != null) {

                HttpSession sesion = request.getSession();

                sesion.setAttribute("usuarioId", user.getId());
                sesion.setAttribute("usuario", user.getUsuario());

                response.sendRedirect("bienvenido.jsp");

            } else {

                response.sendRedirect("login.jsp?error=1");

            }
        }
    }
}

