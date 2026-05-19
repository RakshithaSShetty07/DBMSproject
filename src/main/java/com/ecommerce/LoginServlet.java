 package com.ecommerce;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(

            "jdbc:mysql://localhost:3306/zepto",
            "root",
            "yourpassword");

            PreparedStatement ps =
                    con.prepareStatement(

            "select * from admin where username=? and password=?"

                    );

            ps.setString(1, username);

            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
            	HttpSession session = request.getSession();
            	session.setAttribute("user", username);

            	response.sendRedirect("index.jsp");


            } else {

                response.getWriter().println(

                "<h2 style='color:red;text-align:center'>Invalid Login</h2>"

                );
            }

            con.close();

        } catch(Exception e){

            response.getWriter().println(e);
        }
    }
}