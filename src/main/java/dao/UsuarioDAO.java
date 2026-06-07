package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import modelo.Usuario;
import java.sql.ResultSet;

public class UsuarioDAO {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public boolean registrar(Usuario user) {

        String sql = "INSERT INTO usuarios(usuario, correo, password) VALUES(?,?,?)";

        try {

            con = cn.getConexion();
            ps = con.prepareStatement(sql);

            ps.setString(1, user.getUsuario());
            ps.setString(2, user.getCorreo());
            ps.setString(3, user.getPassword());

            ps.executeUpdate();

            return true;

        } catch (SQLException e) {

            System.out.println("Error: " + e);

            return false;
        }
    }
    public Usuario validar(String usuario, String password) {

    Usuario user = new Usuario();

    String sql = "SELECT * FROM usuarios WHERE usuario=? AND password=?";

    try {

        con = cn.getConexion();

        ps = con.prepareStatement(sql);

        ps.setString(1, usuario);
        ps.setString(2, password);

        rs = ps.executeQuery();

        while (rs.next()) {

            user.setId(rs.getInt("id"));
            user.setUsuario(rs.getString("usuario"));
            user.setCorreo(rs.getString("correo"));
            user.setPassword(rs.getString("password"));

        }

    } catch (Exception e) {

        System.out.println("Error: " + e);

    }

    return user;
}
}
