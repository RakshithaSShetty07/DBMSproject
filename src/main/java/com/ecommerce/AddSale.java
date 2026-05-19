 package com.ecommerce;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddSale")
public class AddSale extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String product = request.getParameter("product_name");

        int quantity = Integer.parseInt(
                request.getParameter("quantity"));

        double amount = Double.parseDouble(
                request.getParameter("total_amount"));

        String date = request.getParameter("sale_date");

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/zepto",
                    "root",
                    "yourpassword");

            PreparedStatement ps = con.prepareStatement(
                    "insert into sales(product_name,quantity,total_amount,sale_date) values(?,?,?,?)");

            ps.setString(1, product);
            ps.setInt(2, quantity);
            ps.setDouble(3, amount);
            ps.setString(4, date);

            int i = ps.executeUpdate();

            if(i > 0) {

                out.println("<h2 style='color:green;text-align:center'>");
                out.println("Sale Added Successfully");
                out.println("</h2>");
            }

        } catch(Exception e) {

            out.println(e);
        }
    }
}