package co.eduges.web;

import java.nio.file.Path;
import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;

public final class Servidor {
  public static void main(String[] argumentos) throws Exception {
    Tomcat servidor = new Tomcat();
    servidor.setBaseDir("temporal-tomcat");
    servidor.setPort(8080);
    servidor.getConnector().setProperty("address", "127.0.0.1");
    Context contexto = servidor.addWebapp("", Path.of("webapp").toAbsolutePath().toString());
    contexto.setParentClassLoader(Servidor.class.getClassLoader());
    Tomcat.addServlet(contexto, "estudiantes", new EstudianteServlet());
    contexto.addServletMappingDecoded("/estudiantes", "estudiantes");
    servidor.start();
    Runtime.getRuntime().addShutdownHook(new Thread(() -> {
      try {
        servidor.stop();
        servidor.destroy();
      } catch (Exception error) {
        System.err.println("Cierre del servidor: " + error.getMessage());
      }
    }));
    System.out.println("EDUGES PRO WEB | Abrir http://localhost:8080/estudiantes");
    servidor.getServer().await();
  }
}
