package co.eduges.web;

import co.eduges.modelo.Estudiante;
import co.eduges.persistencia.EstudianteDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.UUID;

public final class EstudianteServlet extends HttpServlet {
  private static final long serialVersionUID = 1L;
  private final EstudianteDao estudiantes = new EstudianteDao();

  @Override
  public void init() throws ServletException {
    try {
      estudiantes.inicializar();
    } catch (SQLException error) {
      throw new ServletException("No se pudo iniciar la base de datos.", error);
    }
  }

  @Override
  protected void doGet(HttpServletRequest solicitud, HttpServletResponse respuesta)
      throws ServletException, IOException {
    preparar(solicitud, respuesta);
    if (solicitud.getSession().getAttribute("token") == null) {
      solicitud.getSession().setAttribute("token", UUID.randomUUID().toString());
    }
    try {
      String accion = solicitud.getParameter("accion");
      if ("editar".equals(accion) || "eliminar".equals(accion)) {
        var estudiante = estudiantes.buscar(leerId(solicitud));
        if (estudiante.isEmpty()) {
          respuesta.sendError(404, "Estudiante no encontrado.");
          return;
        }
        solicitud.setAttribute("seleccionado", estudiante.get());
      }
      solicitud.setAttribute("estudiantes", estudiantes.listar());
      solicitud.getRequestDispatcher("/WEB-INF/vistas/estudiantes.jsp")
          .forward(solicitud, respuesta);
    } catch (IllegalArgumentException error) {
      respuesta.sendError(400, "El ID debe ser un entero positivo.");
    } catch (SQLException error) {
      registrarError(respuesta, error);
    }
  }

  @Override
  protected void doPost(HttpServletRequest solicitud, HttpServletResponse respuesta)
      throws ServletException, IOException {
    preparar(solicitud, respuesta);
    var sesion = solicitud.getSession(false);
    if (sesion == null || sesion.getAttribute("token") == null
        || !sesion.getAttribute("token").equals(solicitud.getParameter("token"))) {
      respuesta.sendError(403, "Formulario vencido. Vuelva a abrir la página.");
      return;
    }
    try {
      String accion = solicitud.getParameter("accion");
      String mensaje;
      switch (accion == null ? "" : accion) {
        case "crear" -> {
          estudiantes.insertar(leerEstudiante(solicitud, 0));
          mensaje = "creado";
        }
        case "actualizar" -> {
          if (!estudiantes.actualizar(leerEstudiante(solicitud, leerId(solicitud)))) {
            respuesta.sendError(404, "Estudiante no encontrado.");
            return;
          }
          mensaje = "actualizado";
        }
        case "eliminar" -> {
          if (!estudiantes.eliminar(leerId(solicitud))) {
            respuesta.sendError(404, "Estudiante no encontrado.");
            return;
          }
          mensaje = "eliminado";
        }
        default -> {
          respuesta.sendError(400, "Acción inválida.");
          return;
        }
      }
      respuesta.setStatus(303);
      respuesta.setHeader("Location", solicitud.getContextPath()
          + "/estudiantes?resultado=" + mensaje);
    } catch (IllegalArgumentException error) {
      respuesta.sendError(400, error.getMessage());
    } catch (SQLException error) {
      if ("23505".equals(error.getSQLState())) {
        respuesta.sendError(409, "El documento ya está registrado. Regrese al formulario.");
      } else {
        registrarError(respuesta, error);
      }
    }
  }

  private void preparar(HttpServletRequest solicitud, HttpServletResponse respuesta)
      throws java.io.UnsupportedEncodingException {
    solicitud.setCharacterEncoding("UTF-8");
    respuesta.setCharacterEncoding("UTF-8");
    respuesta.setHeader("Cache-Control", "no-store");
    respuesta.setHeader("X-Content-Type-Options", "nosniff");
  }

  private Estudiante leerEstudiante(HttpServletRequest solicitud, long id) {
    return new Estudiante(id, solicitud.getParameter("documento"),
        solicitud.getParameter("nombre"), solicitud.getParameter("curso"));
  }

  private long leerId(HttpServletRequest solicitud) {
    long id = Long.parseLong(solicitud.getParameter("id"));
    if (id <= 0) {
      throw new IllegalArgumentException("ID inválido.");
    }
    return id;
  }

  private void registrarError(HttpServletResponse respuesta, SQLException error)
      throws IOException {
    getServletContext().log("Error JDBC en estudiantes", error);
    respuesta.sendError(500, "No se pudo completar la operación.");
  }
}
