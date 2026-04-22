package com.example;
import java.io.File;

import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;
public class App {
    public static void main(String[] args) throws Exception {
        int port = Integer.parseInt(System.getProperty("port", "8080"));
        String contextPath = System.getProperty("app.path", "/simple");
        if (!contextPath.startsWith("/")) {
            contextPath = "/" + contextPath;
        }
        if ("/".equals(contextPath)) {
            contextPath = "";
        }
        File webRoot = new File(".").getCanonicalFile();
        File classesDir = new File("target/classes").getCanonicalFile();
        File baseDir = new File("tomcat-work").getCanonicalFile();
        Tomcat tomcat = new Tomcat();
        tomcat.setBaseDir(baseDir.getAbsolutePath());
        tomcat.setPort(port);
        tomcat.getConnector();
        Context context = tomcat.addWebapp(contextPath, webRoot.getAbsolutePath());
        context.setParentClassLoader(App.class.getClassLoader());
        if (classesDir.isDirectory()) {
            StandardRoot resources = new StandardRoot(context);
            resources.addPreResources(
                new DirResourceSet(resources, "/WEB-INF/classes", classesDir.getAbsolutePath(), "/")
            );
            context.setResources(resources);
        }
        String openUrl = "http://localhost:" + port + (contextPath.isEmpty() ? "/" : contextPath + "/");
        System.out.println("Open " + openUrl);
        tomcat.start();
        tomcat.getServer().await();
    }
}
