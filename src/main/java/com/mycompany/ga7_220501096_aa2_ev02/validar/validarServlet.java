package com.mycompany.ga7_220501096_aa2_ev02.validar;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "validarServlet", urlPatterns = {"/validar"})
public class validarServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            String usuario = request.getParameter("usuario");
            String password = request.getParameter("password");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
            } catch (ClassNotFoundException ex) {
                Logger.getLogger(validarServlet.class.getName()).log(Level.SEVERE, null, ex);
                response.sendRedirect("error.jsp");
                return;
            }

            String url = "jdbc:mysql://localhost:3306/dbga7220501096aa2ev01";
            try (Connection conexion = DriverManager.getConnection(url, "root", "PasswordMySQL");
                 Statement st = conexion.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM usuarios WHERE username='" + usuario + "' AND password='" + password + "'")) {

                if (rs.next()) {
                    request.getSession().setAttribute("username", usuario);
                    response.sendRedirect("panel.jsp");
                } else {
                    response.sendRedirect("index.html");
                }

            } catch (SQLException ex) {
                Logger.getLogger(validarServlet.class.getName()).log(Level.SEVERE, null, ex);
                response.sendRedirect("error.jsp");
            }
        }
    }

    // Método POST para manejar el formulario correctamente
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    // Método GET por si se accede directamente
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Servlet que valida usuario y contraseña";
    }
}

    
  