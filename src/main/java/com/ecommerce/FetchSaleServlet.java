 package com.ecommerce;

import java.io.*;
import java.sql.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/FetchSaleServlet")

public class FetchSaleServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
    HttpServletResponse response)

    throws ServletException, IOException {

        response.setContentType("text/plain");

        PrintWriter out = response.getWriter();

        int id = Integer.parseInt(
        request.getParameter("sale_id"));

        try{

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con =
            DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/zepto",
            "root",
            "yourpassword");

            PreparedStatement ps =
            con.prepareStatement(
            "SELECT * FROM sales WHERE sale_id=?");

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

                out.print(
                rs.getString("product_name") + "," +
                rs.getInt("quantity") + "," +
                rs.getDouble("total_amount") + "," +
                rs.getDate("sale_date"));
            }

            con.close();

        }catch(Exception e){

            out.print("Error");
        }
    }
}