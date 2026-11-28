package co.eduges.persistencia;

import java.nio.file.Files;
import java.nio.file.Path;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class Conexion {
  private Conexion() {}

  public static Connection abrir() throws SQLException {
    try {
      Files.createDirectories(Path.of("datos"));
    } catch (IOException error) {
      throw new SQLException("No se pudo preparar la carpeta de datos.", error);
    }
    return DriverManager.getConnection("jdbc:h2:file:./datos/eduges", "sa", "");
  }
}
