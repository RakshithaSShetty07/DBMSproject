 package com.ecommerce;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddAdminServlet")

public class AddAdminServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String adminName =
                request.getParameter("admin_name");

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/zepto",
                    "root",
                    "yourpassword");

            PreparedStatement ps = con.prepareStatement(
            "insert into admin(admin_name,username,password) values(?,?,?)"
            );

            ps.setString(1, adminName);
            ps.setString(2, username);
            ps.setString(3, password);

            int i = ps.executeUpdate();

            if(i > 0){

                out.println("<h2 style='color:green;text-align:center;'>");
                out.println("Admin Added Successfully");
                out.println("</h2>");
            }

            con.close();

        } catch(Exception e){

            out.println("<h2 style='color:red;text-align:center;'>");
            out.println(e.getMessage());
            out.println("</h2>");
        }
    }
}