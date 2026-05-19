 package com.ecommerce;

import java.io.*;
import java.sql.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ProductServlet")
public class ProductServlet extends HttpServlet {

    String url = "jdbc:mysql://localhost:3306/zepto";
    String user = "root";
    String pass = "yourpassword";

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(url, user, pass);

            String action = request.getParameter("action");

            // ================= ADD PRODUCT =================
            if ("add".equals(action)) {

                String sql =
                        "INSERT INTO products(Category,name,mrp,discountPercent,availableQuantity,discountedSellingPrice,weightInGms,outOfStock,quantity) " +
                        "VALUES(?,?,?,?,?,?,?,?,?)";

                PreparedStatement ps =
                        con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);

                ps.setString(1, request.getParameter("Category"));
                ps.setString(2, request.getParameter("name"));
                ps.setDouble(3, Double.parseDouble(request.getParameter("mrp")));
                ps.setDouble(4, Double.parseDouble(request.getParameter("discountPercent")));

                int qty = Integer.parseInt(request.getParameter("availableQuantity"));

                ps.setInt(5, qty);
                ps.setDouble(6, Double.parseDouble(request.getParameter("discountedSellingPrice")));
                ps.setInt(7, Integer.parseInt(request.getParameter("weightInGms")));
                ps.setBoolean(8, qty == 0);
                ps.setInt(9, qty);

                ps.executeUpdate();

                // GET AUTO ID
                ResultSet rs = ps.getGeneratedKeys();
                int productId = 0;

                if (rs.next()) {
                    productId = rs.getInt(1);
                }

                request.setAttribute("msg",
                        "Product Added Successfully! Product ID = " + productId);

                RequestDispatcher rd =
                        request.getRequestDispatcher("addProduct.jsp");

                rd.forward(request, response);

                con.close();
                return;
            }

            // ================= UPDATE PRODUCT =================
            else if ("update".equals(action)) {

                PreparedStatement ps = con.prepareStatement(
                        "UPDATE products SET availableQuantity=?, discountedSellingPrice=? WHERE id=?");

                ps.setInt(1, Integer.parseInt(request.getParameter("availableQuantity")));
                ps.setDouble(2, Double.parseDouble(request.getParameter("discountedSellingPrice")));
                ps.setInt(3, Integer.parseInt(request.getParameter("id")));

                ps.executeUpdate();

                request.setAttribute("msg", "Product Updated Successfully!");

                RequestDispatcher rd =
                request.getRequestDispatcher("updateProduct.jsp");

                rd.forward(request, response);

                con.close();
                return;
            }

            // ================= DELETE PRODUCT =================
            else if ("delete".equals(action)) {

                PreparedStatement ps = con.prepareStatement(
                        "DELETE FROM products WHERE id=?");

                ps.setInt(1, Integer.parseInt(request.getParameter("id")));

                ps.executeUpdate();

                request.setAttribute("msg", "Product Deleted Successfully!");

                RequestDispatcher rd =
                        request.getRequestDispatcher("index.jsp");

                rd.forward(request, response);

                con.close();
                return;
            }

        } catch (Exception e) {

            PrintWriter out = response.getWriter();
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        }
    }
}