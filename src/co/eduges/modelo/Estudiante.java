package co.eduges.modelo;

/** Datos de un estudiante del módulo académico. */
public record Estudiante(long id, String documento, String nombre, String curso) {
  public Estudiante {
    documento = validar(documento, "Documento", 30);
    nombre = validar(nombre, "Nombre", 100);
    curso = validar(curso, "Curso", 40);
  }

  private static String validar(String valor, String campo, int limite) {
    if (valor == null || valor.isBlank() || valor.strip().length() > limite) {
      throw new IllegalArgumentException(campo + " obligatorio, máximo " + limite + " caracteres.");
    }
    return valor.strip();
  }
}
