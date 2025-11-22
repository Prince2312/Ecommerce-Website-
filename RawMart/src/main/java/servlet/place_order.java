package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Cart;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/place_order")
public class place_order extends HttpServlet {

    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // LOGIN CHECK
        Object user = session.getAttribute("auth");
        if (user == null) {
            // not logged in
            response.sendRedirect("login.jsp?error=Please Login First");
            return;
        }

        // CART CHECK
        ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart_list");
        if (cart_list == null || cart_list.isEmpty()) {
            response.sendRedirect("cart.jsp?error=Your cart is empty");
            return;
        }

        // ORDER SUCCESS → CLEAR CART
        session.removeAttribute("cart_list");

        // redirect to success page
        response.sendRedirect("order_success.jsp");
    }
}
