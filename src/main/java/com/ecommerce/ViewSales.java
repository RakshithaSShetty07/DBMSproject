 package com.ecommerce;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ViewSales")
public class ViewSales extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/zepto",
                    "root",
                    "yourpassword");

            PreparedStatement ps =
                    con.prepareStatement("SELECT * FROM sales");

            ResultSet rs = ps.executeQuery();

            request.setAttribute("rs", rs);

            RequestDispatcher rd =
                    request.getRequestDispatcher("view.jsp");

            rd.forward(request, response);

        } catch(Exception e) {
            response.getWriter().println(e);
        }
    }
}