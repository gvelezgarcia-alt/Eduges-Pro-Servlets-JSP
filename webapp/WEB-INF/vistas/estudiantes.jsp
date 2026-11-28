<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,co.eduges.modelo.Estudiante" %>
<%!
  private String escapar(String valor) {
    if (valor == null) return "";
    return valor.replace("&", "&amp;").replace("<", "&lt;")
        .replace(">", "&gt;").replace(String.valueOf((char) 34), "&quot;").replace("'", "&#39;");
  }
%>
<%
  List<Estudiante> estudiantes = (List<Estudiante>) request.getAttribute("estudiantes");
  Estudiante seleccionado = (Estudiante) request.getAttribute("seleccionado");
  boolean eliminar = "eliminar".equals(request.getParameter("accion"));
  String token = escapar((String) session.getAttribute("token"));
  String base = request.getContextPath();
  String resultado = request.getParameter("resultado");
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Estudiantes | Eduges Pro</title>
  <link rel="stylesheet" href="<%= base %>/estilos.css">
</head>
<body>
<header><a href="<%= base %>/estudiantes">Eduges Pro</a><span>Gestión académica</span></header>
<main>
  <h1>Estudiantes</h1>
  <p class="intro">Registro y consulta de estudiantes por curso.</p>
  <% if ("creado".equals(resultado) || "actualizado".equals(resultado)
      || "eliminado".equals(resultado)) { %>
    <p class="mensaje" role="status">Estudiante <%= resultado %> correctamente.</p>
  <% } %>
  <div class="paneles">
  <section class="panel">
  <% if (eliminar && seleccionado != null) { %>
    <h2>Confirmar eliminación</h2>
    <p>Se eliminará el registro de <strong><%= escapar(seleccionado.nombre()) %></strong>.</p>
    <form action="<%= base %>/estudiantes" method="post">
      <input type="hidden" name="token" value="<%= token %>">
      <input type="hidden" name="accion" value="eliminar">
      <input type="hidden" name="id" value="<%= seleccionado.id() %>">
      <button class="peligro" type="submit">Eliminar estudiante</button>
      <a href="<%= base %>/estudiantes">Cancelar</a>
    </form>
  <% } else { %>
    <h2><%= seleccionado == null ? "Registrar estudiante" : "Editar estudiante" %></h2>
    <form action="<%= base %>/estudiantes" method="post">
      <input type="hidden" name="token" value="<%= token %>">
      <input type="hidden" name="accion" value="<%= seleccionado == null ? "crear" : "actualizar" %>">
      <% if (seleccionado != null) { %>
        <input type="hidden" name="id" value="<%= seleccionado.id() %>">
      <% } %>
      <label for="documento">Documento</label>
      <input id="documento" name="documento" maxlength="30" required
          value="<%= seleccionado == null ? "" : escapar(seleccionado.documento()) %>">
      <label for="nombre">Nombre completo</label>
      <input id="nombre" name="nombre" maxlength="100" required
          value="<%= seleccionado == null ? "" : escapar(seleccionado.nombre()) %>">
      <label for="curso">Curso</label>
      <input id="curso" name="curso" maxlength="40" required
          value="<%= seleccionado == null ? "" : escapar(seleccionado.curso()) %>">
      <button type="submit"><%= seleccionado == null ? "Guardar estudiante" : "Guardar cambios" %></button>
      <% if (seleccionado != null) { %><a href="<%= base %>/estudiantes">Cancelar</a><% } %>
    </form>
  <% } %>
  </section>
  <section class="panel listado">
    <h2>Estudiantes registrados</h2>
    <form class="busqueda" method="get" action="<%= base %>/estudiantes">
      <input type="hidden" name="accion" value="editar">
      <label for="buscar-id">Buscar por ID para editar</label>
      <input id="buscar-id" type="number" min="1" name="id" required>
      <button type="submit">Buscar</button>
    </form>
    <% if (estudiantes.isEmpty()) { %><p>Todavía no hay estudiantes registrados.</p><% } else { %>
    <div class="tabla"><table>
      <thead><tr><th>ID</th><th>Documento</th><th>Nombre</th><th>Curso</th><th>Acciones</th></tr></thead>
      <tbody>
      <% for (Estudiante estudiante : estudiantes) { %>
        <tr>
          <td><%= estudiante.id() %></td><td><%= escapar(estudiante.documento()) %></td>
          <td><%= escapar(estudiante.nombre()) %></td><td><%= escapar(estudiante.curso()) %></td>
          <td><a href="<%= base %>/estudiantes?accion=editar&amp;id=<%= estudiante.id() %>">Editar</a>
          <a class="borrar" href="<%= base %>/estudiantes?accion=eliminar&amp;id=<%= estudiante.id() %>">Eliminar</a></td>
        </tr>
      <% } %>
      </tbody>
    </table></div>
    <% } %>
  </section>
  </div>
</main>
<footer>Gisfredo Vélez García · SENA · Ficha 3186704</footer>
</body>
</html>
