package dao;

import config.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import modelo.DetallePedido;
import modelo.Pedido;

public class PedidoDAO {

    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public int guardarPedido(Pedido pedido) {

        int idPedido = 0;

        String sql = "INSERT INTO pedidos(usuario_id,direccion,ciudad,telefono,total) "
                + "VALUES(?,?,?,?,?)";

        try {

            con = cn.getConexion();

            ps = con.prepareStatement(
                    sql,
                    Statement.RETURN_GENERATED_KEYS
            );

            ps.setInt(1, pedido.getUsuarioId());
            ps.setString(2, pedido.getDireccion());
            ps.setString(3, pedido.getCiudad());
            ps.setString(4, pedido.getTelefono());
            ps.setDouble(5, pedido.getTotal());

            ps.executeUpdate();

            rs = ps.getGeneratedKeys();

            if (rs.next()) {

                idPedido = rs.getInt(1);

            }

        } catch (Exception e) {

            System.out.println("Error al guardar pedido: " + e);

        }

        return idPedido;
    }

    public void guardarDetalle(
            int pedidoId,
            int productoId,
            int cantidad,
            double precio) {

        String sql =
                "INSERT INTO detalle_pedido(pedido_id,producto_id,cantidad,precio) "
                + "VALUES(?,?,?,?)";

        try {

            con = cn.getConexion();

            ps = con.prepareStatement(sql);

            ps.setInt(1, pedidoId);
            ps.setInt(2, productoId);
            ps.setInt(3, cantidad);
            ps.setDouble(4, precio);

            ps.executeUpdate();

        } catch (Exception e) {

            System.out.println("Error al guardar detalle: " + e);

        }
    }

    public List<Pedido> listarPorUsuario(int usuarioId) {

        List<Pedido> lista = new ArrayList<>();

        String sql =
                "SELECT * FROM pedidos WHERE usuario_id=? ORDER BY id DESC";

        try {

            con = cn.getConexion();

            ps = con.prepareStatement(sql);

            ps.setInt(1, usuarioId);

            rs = ps.executeQuery();

            while (rs.next()) {

                Pedido p = new Pedido();

                p.setId(rs.getInt("id"));
                p.setUsuarioId(rs.getInt("usuario_id"));
                p.setDireccion(rs.getString("direccion"));
                p.setCiudad(rs.getString("ciudad"));
                p.setTelefono(rs.getString("telefono"));
                p.setTotal(rs.getDouble("total"));

                lista.add(p);

            }

        } catch (Exception e) {

            System.out.println("Error al listar pedidos: " + e);

        }

        return lista;
    }

    public List<DetallePedido> obtenerDetallePedido(int pedidoId) {

        List<DetallePedido> lista = new ArrayList<>();

        String sql =
                "SELECT p.nombre, d.cantidad, d.precio "
                + "FROM detalle_pedido d "
                + "INNER JOIN productos p ON d.producto_id = p.id "
                + "WHERE d.pedido_id=?";

        try {

            con = cn.getConexion();

            ps = con.prepareStatement(sql);

            ps.setInt(1, pedidoId);

            rs = ps.executeQuery();

            while (rs.next()) {

                DetallePedido d = new DetallePedido();

                d.setProducto(rs.getString("nombre"));
                d.setCantidad(rs.getInt("cantidad"));
                d.setPrecio(rs.getDouble("precio"));

                lista.add(d);

            }

        } catch (Exception e) {

            System.out.println("Error al obtener detalle pedido: " + e);

        }

        return lista;
    }
}