 package com.ecommerce;

import java.io.*;
import java.sql.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteSale")

public class DeleteSale extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {

        int id = Integer.parseInt(
                request.getParameter("sale_id"));

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/zepto",
                    "root",
                    "yourpassword");

            PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM sales WHERE sale_id=?");

            ps.setInt(1, id);

            int i = ps.executeUpdate();

            if(i > 0) {

                response.sendRedirect(
                "deleteSale.jsp?msg=Sale Deleted Successfully");

            } else {

                response.sendRedirect(
                "deleteSale.jsp?msg=Sale ID Not Found");
            }

            con.close();

        } catch(Exception e) {

            response.getWriter().println(e);
        }
    }
}