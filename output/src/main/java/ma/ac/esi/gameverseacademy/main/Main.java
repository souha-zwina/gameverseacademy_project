package ma.ac.esi.gameverseacademy.main;

import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.Context;
import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;
import java.io.File;

public class Main {
    public static void main(String[] args) throws Exception {

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(8080);
        tomcat.getConnector();

        // Chemin absolu vers webapp
        String webappDir = new File("src/main/webapp").getAbsolutePath();
        String classesDir = new File("target/classes").getAbsolutePath();

        System.out.println("📁 Webapp : " + webappDir);
        System.out.println("📁 Classes : " + classesDir);

        Context ctx = tomcat.addWebapp("/GameVerseAcademy", webappDir);

        // Ajoute les classes compilées
        WebResourceRoot resources = new StandardRoot(ctx);
        resources.addPreResources(new DirResourceSet(
            resources,
            "/WEB-INF/classes",
            classesDir,
            "/"
        ));
        ctx.setResources(resources);

        tomcat.start();
        System.out.println("✅ Serveur démarré sur http://localhost:8080/GameVerseAcademy");
        tomcat.getServer().await();
    }
}  