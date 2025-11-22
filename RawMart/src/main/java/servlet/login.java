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
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class login extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public login() {
        super();
        // TODO Auto-generated constructor stub
    }

	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
	}
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		PrintWriter out = response.getWriter();
		
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		try {
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/prince", "root", "Root");
			
			String sql = "select password from student where email=?";
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, email);
			
			ResultSet rs = pst.executeQuery();

			if(rs.next()) {  // Move cursor to first row
			    String stored_psw = rs.getString(1);
			    if(password.equals(stored_psw)) {
			        out.println("<h1 style='color:green'>You are Logged In</h1>");
			        response.sendRedirect("index.jsp");
			    } else {
			        out.println("<h1 style='color:red'>Invalid password</h1>");
			    }
			} else {
			    out.println("<h1 style='color:red'>No user found with this email</h1>");
			}

			
		} catch(SQLException e) {
			e.printStackTrace();
		}
	}


	public void destroy() {
		// TODO Auto-generated method stub
	}

	
	
}
