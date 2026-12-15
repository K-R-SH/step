import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import java.io.File;
public class Launch {
  public static void main(String[] a) throws Exception {
    Tomcat t = new Tomcat();
    t.setBaseDir(a[1]);
    t.setPort(8989);
    t.getConnector();
    Context c = t.addWebapp("", new File(a[0]).getAbsolutePath());
    t.start();
    t.getServer().await();
  }
}
