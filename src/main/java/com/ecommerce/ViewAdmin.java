 package com.ecommerce;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewAdmin")

public class ViewAdmin extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/zepto",
                    "root",
                    "yourpassword");

            Statement st = con.createStatement();

            ResultSet rs =
            st.executeQuery("select * from admin");

            out.println("<html>");
            out.println("<head>");

            out.println("<title>View Admin</title>");

            out.println("<style>");

            out.println("body{");
            out.println("font-family:Poppins,sans-serif;");
            out.println("background:linear-gradient(135deg,#0f172a,#1e293b);");
            out.println("margin:0;");
            out.println("padding:40px;");
            out.println("}");

            out.println(".container{");
            out.println("width:90%;");
            out.println("margin:auto;");
            out.println("background:white;");
            out.println("padding:30px;");
            out.println("border-radius:20px;");
            out.println("box-shadow:0 10px 30px rgba(0,0,0,0.3);");
            out.println("}");

            out.println("h1{");
            out.println("text-align:center;");
            out.println("color:#7e22ce;");
            out.println("margin-bottom:30px;");
            out.println("}");

            out.println("table{");
            out.println("width:100%;");
            out.println("border-collapse:collapse;");
            out.println("}");

            out.println("th{");
            out.println("background:#7e22ce;");
            out.println("color:white;");
            out.println("padding:15px;");
            out.println("font-size:18px;");
            out.println("}");

            out.println("td{");
            out.println("padding:14px;");
            out.println("text-align:center;");
            out.println("border-bottom:1px solid #ddd;");
            out.println("font-size:17px;");
            out.println("}");

            out.println("tr:nth-child(even){");
            out.println("background:#f3f4f6;");
            out.println("}");

            out.println("tr:hover{");
            out.println("background:#ede9fe;");
            out.println("}");

            out.println(".btn{");
            out.println("display:inline-block;");
            out.println("margin-top:25px;");
            out.println("padding:12px 25px;");
            out.println("background:#7e22ce;");
            out.println("color:white;");
            out.println("text-decoration:none;");
            out.println("border-radius:10px;");
            out.println("font-size:16px;");
            out.println("}");

            out.println(".btn:hover{");
            out.println("background:#6b21a8;");
            out.println("}");

            out.println("</style>");

            out.println("</head>");

            out.println("<body>");

            out.println("<div class='container'>");

            out.println("<h1> Admin List</h1>");

            out.println("<table>");

            out.println("<tr>");
            out.println("<th>ID</th>");
            out.println("<th>Admin Name</th>");
            out.println("<th>Username</th>");
            out.println("<th>Password</th>");
            out.println("</tr>");

            while(rs.next()){

                out.println("<tr>");

                out.println("<td>");
                out.println(rs.getInt("id"));
                out.println("</td>");

                out.println("<td>");
                out.println(rs.getString("admin_name"));
                out.println("</td>");

                out.println("<td>");
                out.println(rs.getString("username"));
                out.println("</td>");

                out.println("<td>");
                out.println(rs.getString("password"));
                out.println("</td>");

                out.println("</tr>");
            }

            out.println("</table>");

            out.println("<center>");
            out.println("<a class='btn' href='index.jsp'>Back to Dashboard</a>");
            out.println("</center>");

            out.println("</div>");

            out.println("</body>");
            out.println("</html>");

            con.close();

        } catch(Exception e){

            out.println("<h2 style='color:red;text-align:center;'>");
            out.println("Error : " + e.getMessage());
            out.println("</h2>");
        }
    }
}