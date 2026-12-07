/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author Koji
 */
import javax.servlet.*;
import java.util.Date;
import java.util.concurrent.atomic.AtomicInteger;
import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

public class DateHeaderFooterServletContext implements ServletContextListener, HttpSessionListener {
    public static final String visitCount = "visitCounter";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        //time initialization
        ServletContext context = sce.getServletContext();
        Date timeNow = new Date();
        context.setAttribute("timeNow", timeNow);
        
        //header and footer initialization
        context.setAttribute("header", "header.jsp");
        context.setAttribute("footer", "footer.jsp");
        
        //visitor counter
        context.setAttribute(visitCount, new AtomicInteger(0));
    }
    
    @Override
    public void sessionCreated(HttpSessionEvent se) {
        //visitor counter increment
        ServletContext context = se.getSession().getServletContext();
        AtomicInteger counter = (AtomicInteger) context.getAttribute(visitCount);

        if (counter != null) {
            counter.incrementAndGet();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        throw new UnsupportedOperationException("Not supported yet."); //To change body of generated methods, choose Tools | Templates.
    }
    
}
