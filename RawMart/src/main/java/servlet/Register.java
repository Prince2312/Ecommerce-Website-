package servlet;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/Jsp")
public class Register extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Register() {
        super();
    }

    public void init(ServletConfig config) throws ServletException {
        // Load MySQL JDBC driver during servlet initialization
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL JDBC Driver loaded successfully!");
        } catch (ClassNotFoundException e) {
            throw new ServletException("MySQL JDBC Driver not found. Add mysql-connector-java.jar to WEB-INF/lib", e);
        }
    }

    protected void service(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");

        // Input validation
        if (name == null || name.trim().isEmpty() || 
            email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            out.println("<h1 style='color:red'>Please fill all required fields!</h1>");
            return;
        }

        Connection con = null;
        PreparedStatement pst = null;

        try {
            // Database connection
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/prince", "root", "Root");
            
            // Prepare SQL insert
            String sql = "INSERT INTO student VALUES (?, ?, ?, ?)";
            pst = con.prepareStatement(sql);
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, password);
            pst.setString(4, mobile);
            
            int count = pst.executeUpdate();

            if (count > 0) {
                out.println("<h1 style='color:green'>Registration Successful, " + name + "!</h1>");
                out.println("<p><a href='login.html'>Click here to login</a></p>");
            } else {
                out.println("<h1 style='color:red'>Registration Failed. Please try again.</h1>");
            }

        } catch (SQLException e) {
            e.printStackTrace(out);
            out.println("<h1 style='color:red'>Database error: " + e.getMessage() + "</h1>");
        } finally {
            // Close resources
            try {
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public void destroy() {
        // Cleanup code if needed
    }
}