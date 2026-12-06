/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.RequestDispatcher;

//import to tell the time
import java.util.Date;
import javax.servlet.ServletContext;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Vaughn
 */
public class LoginServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        //tell the time (Freezes once displayed; may not be needed since it will be placed in footer of jsps instead
        //this will just store the time (instructions indicate it to be displayed, so idk)
        ServletContext context = getServletContext();
        Date timeNow = (Date) context.getAttribute("timeNow");

        /* //Displays the time (causes the freeze)
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Log-in Servlet</title>");
            out.println("</head>");
            out.println("<body>");

            out.println("<h1>The date is: </h1>" + timeNow);

            out.println("</body>");
            out.println("</html>");
        }
         */
        //initialize
        String validUserName="";
        String validPassword="";
        String inputUsername = "";
        String inputPassword = "";
        String userType = request.getParameter("role");
        
        //get user input
        inputUsername = request.getParameter("userName");
        inputPassword = request.getParameter("password");
        
        //check if null
        if (userType == null || inputUsername == null || inputPassword == null) {
            response.sendRedirect("index.jsp");
            return;
        }
        
        //check which role
        if(userType.equals("staff")) {
                validUserName = getInitParameter("staffUserName");
                validPassword = getInitParameter("staffPassword");
        }
        else if(userType.equals("customer")) {
                validUserName = getInitParameter("customerUserName");
                validPassword = getInitParameter("customerPassword");
        }
        
        //validation of user input
        if (inputUsername.isEmpty() && inputPassword.isEmpty()) {
            request.setAttribute("errorMessage", "NO USERNAME AND PASSWORD WAS INPUTTED");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        } else if (inputUsername.isEmpty()) {
            request.setAttribute("errorMessage", "NO USERNAME WAS INPUTTED");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        } else if (inputPassword.isEmpty()) {
            request.setAttribute("errorMessage", "NO PASSWORD WAS INPUTTED");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }

        if (!inputUsername.equals(validUserName) && !inputPassword.equals(validPassword)) {
            request.setAttribute("errorMessage", "INVALID USERNAME AND PASSWORD");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }
        
        if (!inputUsername.equals(validUserName)) {
            request.setAttribute("errorMessage", "INVALID USERNAME");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }

        if (!inputPassword.equals(validPassword)) {
            request.setAttribute("errorMessage", "INVALID PASSWORD");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }

        //if success
        HttpSession session = request.getSession(); 
        session.setAttribute("username", inputUsername);
        session.setAttribute("validUserName", validUserName);
        session.setAttribute("role", userType);
        
        //visit counter increment code
        Integer visitCounter = (Integer) context.getAttribute("visitCounter");
        if (visitCounter == null) {
            visitCounter = 0;
        }
        visitCounter = visitCounter + 1;
        context.setAttribute("visitCounter", visitCounter);
        
        response.sendRedirect(userType + ".jsp");
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
