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
import java.io.PrintWriter;
import java.util.ArrayList;

@WebServlet("/add_to_cart")
public class add_to_cart extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 
    public add_to_cart() {
        super();
        // TODO Auto-generated constructor stub
    }

	public void init(ServletConfig config) throws ServletException {
		// TODO Auto-generated method stub
	}
	
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out =     response.getWriter();  
		ArrayList<Cart> cartlist = new ArrayList<Cart>();
		int id =  Integer.parseInt(request.getParameter("id"));
		Cart cart = new Cart();
		cart.setId(id);
		cart.setQuantity(1);
		HttpSession session = request.getSession();
		ArrayList<Cart> cart_list =  (ArrayList<Cart>) session.getAttribute("cart_list");
		
		if(cart_list==null) {
			cartlist.add(cart);
			session.setAttribute("cart_list", cartlist);
			response.sendRedirect("index.jsp");
		} else {
			cartlist=cart_list;
			boolean exist=false;
			
			for(Cart c1:cartlist) {
				if(c1.getId()==id) {
					out.println("Item already exist");
					c1.setQuantity(c1.getQuantity()+1);
					exist = true;
					break;
				}
				
			}
			if(!exist) {
				cartlist.add(cart);
				response.sendRedirect("index.jsp");
			}
		}
		
		}
	

	public void destroy() {
		// TODO Auto-generated method stub
	}

}
