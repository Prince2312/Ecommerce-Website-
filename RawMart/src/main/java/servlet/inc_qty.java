package servlet;

import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Cart;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/inc_qty")
public class inc_qty extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public inc_qty() {
        super();
        // TODO Auto-generated constructor stub
    }

	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
	}
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int id =Integer.parseInt(request.getParameter("id"));
		HttpSession session = request.getSession();
		ArrayList<Cart> cart_list =(ArrayList<Cart>)session.getAttribute("cart_list");
		for(Cart c:cart_list) {
			if(c.getId()==id) {
			c.setQuantity(c.getQuantity()+1);
			break;
		}
		}
		response.sendRedirect("cart.jsp");
	}

	public void destroy() {
		// TODO Auto-generated method stub
	}

}
