package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Cart;
import model.Product;

public class Product_dao {

    private Connection con;
   
    private String query;

    public Product_dao(Connection con) {
        this.con = con;
    }

    public List<Product> getAllProduct() {
        List<Product> pro = new ArrayList<>();

        // ✅ Make sure this is your actual table name (e.g., 'products')
         query = "SELECT * FROM product";

        try (PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Product p1 = new Product();
                p1.setId(rs.getInt("id"));
                p1.setName(rs.getString("name"));
                p1.setCategory(rs.getString("category"));
                p1.setPrice(rs.getFloat("price"));
                p1.setImage(rs.getString("image"));
                pro.add(p1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return pro;
    }
    
    //Get Cart list
    
    public List<Cart> getCartproduct(ArrayList<Cart> cartlist) {
        List<Cart> arraylist = new ArrayList<>();

        if (cartlist != null && !cartlist.isEmpty()) {
            String query = "SELECT * FROM product WHERE id = ?";

            for (Cart c1 : cartlist) {
                try (PreparedStatement pst = con.prepareStatement(query)) {
                    pst.setInt(1, c1.getId());

                    try (ResultSet rs = pst.executeQuery()) {
                        while (rs.next()) {
                            Cart cart = new Cart();
                            cart.setId(rs.getInt("id"));
                            cart.setName(rs.getString("name"));
                            cart.setCategory(rs.getString("category"));
                            cart.setPrice(rs.getFloat("price"));
                            cart.setImage(rs.getString("image"));
                            cart.setQuantity(c1.getQuantity()); // ✅ from input cart
                            arraylist.add(cart);
                        }
                    }

                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }

        return arraylist;
    }
    
    //Get Mobiles and tablets
    
    public List<Product> getMobileandTablets() {
        List<Product> pro = new ArrayList<>();

        // ✅ Make sure this is your actual table name (e.g., 'products')
         query = "SELECT * FROM product WHERE category='Mobiles & Tablet'";

        try (PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Product p1 = new Product();
                p1.setId(rs.getInt("id"));
                p1.setName(rs.getString("name"));
                p1.setCategory(rs.getString("category"));
                p1.setPrice(rs.getFloat("price"));
                p1.setImage(rs.getString("image"));
                pro.add(p1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return pro;
    }
    
    
//Get Mobiles and tablets
    
    public List<Product> getFashion() {
        List<Product> pro = new ArrayList<>();

        // ✅ Make sure this is your actual table name (e.g., 'products')
         query = "SELECT * FROM product WHERE category='fashion'";

        try (PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Product p1 = new Product();
                p1.setId(rs.getInt("id"));
                p1.setName(rs.getString("name"));
                p1.setCategory(rs.getString("category"));
                p1.setPrice(rs.getFloat("price"));
                p1.setImage(rs.getString("image"));
                pro.add(p1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return pro;
    }    
        public List<Product> getHomeFurniture() {
            List<Product> pro = new ArrayList<>();

            // ✅ Make sure this is your actual table name (e.g., 'products')
             query = "SELECT * FROM product WHERE category='home and furniture '";

            try (PreparedStatement pst = con.prepareStatement(query);
                 ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {
                    Product p1 = new Product();
                    p1.setId(rs.getInt("id"));
                    p1.setName(rs.getString("name"));
                    p1.setCategory(rs.getString("category"));
                    p1.setPrice(rs.getFloat("price"));
                    p1.setImage(rs.getString("image"));
                    pro.add(p1);
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }

            return pro;
    }
        public List<Product> getElectronics() {
            List<Product> pro = new ArrayList<>();

            // ✅ Make sure this is your actual table name (e.g., 'products')
             query = "SELECT * FROM product WHERE category='electronics'";

            try (PreparedStatement pst = con.prepareStatement(query);
                 ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {
                    Product p1 = new Product();
                    p1.setId(rs.getInt("id"));
                    p1.setName(rs.getString("name"));
                    p1.setCategory(rs.getString("category"));
                    p1.setPrice(rs.getFloat("price"));
                    p1.setImage(rs.getString("image"));
                    pro.add(p1);
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }

            return pro;
    }
        
        public List<Product> getBeauty() {
            List<Product> pro = new ArrayList<>();

            // ✅ Make sure this is your actual table name (e.g., 'products')
             query = "SELECT * FROM product WHERE category='beauty'";

            try (PreparedStatement pst = con.prepareStatement(query);
                 ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {
                    Product p1 = new Product();
                    p1.setId(rs.getInt("id"));
                    p1.setName(rs.getString("name"));
                    p1.setCategory(rs.getString("category"));
                    p1.setPrice(rs.getFloat("price"));
                    p1.setImage(rs.getString("image"));
                    pro.add(p1);
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }

            return pro;
    }
        
        public List<Product> getTvApliences() {
            List<Product> pro = new ArrayList<>();

            // ✅ Make sure this is your actual table name (e.g., 'products')
             query = "SELECT * FROM product WHERE category='tvapliences'";

            try (PreparedStatement pst = con.prepareStatement(query);
                 ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {
                    Product p1 = new Product();
                    p1.setId(rs.getInt("id"));
                    p1.setName(rs.getString("name"));
                    p1.setCategory(rs.getString("category"));
                    p1.setPrice(rs.getFloat("price"));
                    p1.setImage(rs.getString("image"));
                    pro.add(p1);
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }

            return pro;
    }
        
        public List<Product> getGrocery() {
            List<Product> pro = new ArrayList<>();

            // ✅ Make sure this is your actual table name (e.g., 'products')
             query = "SELECT * FROM product WHERE category='grocery'";

            try (PreparedStatement pst = con.prepareStatement(query);
                 ResultSet rs = pst.executeQuery()) {

                while (rs.next()) {
                    Product p1 = new Product();
                    p1.setId(rs.getInt("id"));
                    p1.setName(rs.getString("name"));
                    p1.setCategory(rs.getString("category"));
                    p1.setPrice(rs.getFloat("price"));
                    p1.setImage(rs.getString("image"));
                    pro.add(p1);
                }

            } catch (SQLException e) {
                e.printStackTrace();
            }

            return pro;
    }

}
