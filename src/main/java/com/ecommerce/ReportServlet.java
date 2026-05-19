 package com.ecommerce;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ReportServlet")

public class ReportServlet extends HttpServlet {

    private static final String URL =
            "jdbc:mysql://localhost:3306/zepto";

    private static final String USER = "root";

    private static final String PASS = "yourpassword";

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)

            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        String action =
                request.getParameter("action");

        try {

            Class.forName(
                    "com.mysql.cj.jdbc.Driver");

            Connection con =
                    DriverManager.getConnection(
                            URL, USER, PASS);

            out.println("<html><head><title>Reports</title>");

            out.println("<style>");

            out.println("body{font-family:Poppins;background:#f4f4f4;padding:30px;text-align:center;}");

            out.println("table{width:90%;margin:auto;border-collapse:collapse;background:white;border-radius:20px;overflow:hidden;box-shadow:0 5px 20px rgba(0,0,0,0.2);}");

            out.println("th{background:#6a1b9a;color:white;padding:15px;}");

            out.println("td{padding:12px;border-bottom:1px solid #ddd;}");

            out.println("tr:hover{background:#f3e5f5;}");

            out.println("h2{color:#6a1b9a;margin-bottom:20px;}");

            out.println("a{display:inline-block;margin-top:20px;padding:12px 20px;background:#6a1b9a;color:white;text-decoration:none;border-radius:10px;}");

            out.println(".low{color:red;font-weight:bold;}");

            out.println("</style>");

            out.println("</head><body>");

            // OUT OF STOCK
            if(action.equals("outofstock")){

                out.println("<h2>Out Of Stock Products</h2>");

                String sql =
                        "SELECT name, Category, quantity " +
                        "FROM products WHERE quantity = 0";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Name</th>");
                out.println("<th>Category</th>");
                out.println("<th>Quantity</th>");

                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getString("Category") +
                            "</td>");

                    out.println("<td class='low'>" +
                            rs.getInt("quantity") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }
            // LOW STOCK
         
            else if(action.equals("lowstock")){

                out.println("<h2>Low Stock Products</h2>");

                String sql =
                        "SELECT name, Category, quantity " +
                        "FROM products " +
                        "WHERE quantity > 0 AND quantity < 5";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                printHeader(out);

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getString("Category") +
                            "</td>");

                    out.println("<td class='low'>" +
                            rs.getInt("quantity") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }
            // HIGH PRICE PRODUCTS
            else if(action.equals("highprice")){

                out.println("<h2>High Price Products</h2>");

                String sql =
                        "SELECT name, Category, discountedSellingPrice " +
                        "FROM products " +
                        "ORDER BY discountedSellingPrice DESC LIMIT 10";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Name</th>");
                out.println("<th>Category</th>");
                out.println("<th>Price</th>");

                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getString("Category") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("discountedSellingPrice") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }

            // LOW PRICE PRODUCTS
            else if(action.equals("lowprice")){

                out.println("<h2>Low Price Products</h2>");

                String sql =
                        "SELECT name, Category, discountedSellingPrice " +
                        "FROM products " +
                        "WHERE discountedSellingPrice > 0 " +
                        "ORDER BY discountedSellingPrice ASC LIMIT 10";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Name</th>");
                out.println("<th>Category</th>");
                out.println("<th>Price</th>");

                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getString("Category") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("discountedSellingPrice") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }
            // BEST SELLING PRODUCTS
            else if(action.equals("bestselling")){

                out.println("<h2>Best Selling Products</h2>");

                String sql =
                        "SELECT name, quantity, discountedSellingPrice, " +
                        "(quantity * discountedSellingPrice) AS totalSales " +
                        "FROM products " +
                        "ORDER BY totalSales DESC LIMIT 10";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Product</th>");
                out.println("<th>Quantity</th>");
                out.println("<th>Price</th>");
                out.println("<th>Total Sales</th>");

                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getInt("quantity") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("discountedSellingPrice") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("totalSales") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }
         // TOP DISCOUNT PRODUCTS
            else if(action.equals("discount")){

                out.println("<h2>Top Discount Products</h2>");

                String sql =
                        "SELECT name, Category, discountPercent, mrp, discountedSellingPrice " +
                        "FROM products " +
                        "ORDER BY discountPercent DESC LIMIT 10";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");
                out.println("<th>Name</th>");
                out.println("<th>Category</th>");
                out.println("<th>Discount%</th>");
                out.println("<th>MRP</th>");
                out.println("<th>Selling Price</th>");
                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" + rs.getString("name") + "</td>");
                    out.println("<td>" + rs.getString("Category") + "</td>");
                    out.println("<td>" + rs.getDouble("discountPercent") + "%</td>");
                    out.println("<td>&#8377;" + rs.getDouble("mrp") + "</td>");
                    out.println("<td>&#8377;" + rs.getDouble("discountedSellingPrice") + "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }

            // TOP 5 SELLING PRODUCTS
            else if(action.equals("top5")){

                out.println("<h2>Top 5 Selling Products</h2>");

                String sql =
                        "SELECT name, quantity, discountedSellingPrice, " +
                        "(quantity * discountedSellingPrice) AS totalSales " +
                        "FROM products " +
                        "ORDER BY totalSales DESC LIMIT 5";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Product</th>");
                out.println("<th>Quantity</th>");
                out.println("<th>Price</th>");
                out.println("<th>Total Sales</th>");

                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getInt("quantity") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("discountedSellingPrice") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("totalSales") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }

            // TOTAL SALES REPORT
            else if(action.equals("totalsales")){

                out.println("<h2>Total Sales Report</h2>");

                String sql =
                        "SELECT SUM(quantity * discountedSellingPrice) AS totalRevenue " +
                        "FROM products";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Total Revenue</th>");

                out.println("</tr>");

                if(rs.next()){

                    out.println("<tr>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("totalRevenue") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }

            // CATEGORY WISE COUNT
            else if(action.equals("categorycount")){

                out.println("<h2>Category Wise Product Count</h2>");

                String sql =
                        "SELECT Category, COUNT(*) AS totalProducts " +
                        "FROM products GROUP BY Category";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Category</th>");
                out.println("<th>Total Products</th>");

                out.println("</tr>");

                while(rs.next()){

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("Category") +
                            "</td>");

                    out.println("<td>" +
                            rs.getInt("totalProducts") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }

            // AVERAGE PRODUCT PRICE
            else if(action.equals("averageprice")){

                out.println("<h2>Average Product Price</h2>");

                String sql =
                        "SELECT AVG(discountedSellingPrice) AS averagePrice " +
                        "FROM products";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ResultSet rs =
                        ps.executeQuery();

                out.println("<table>");

                out.println("<tr>");

                out.println("<th>Average Price</th>");

                out.println("</tr>");

                if(rs.next()){

                    out.println("<tr>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("averagePrice") +
                            "</td>");

                    out.println("</tr>");
                }

                out.println("</table>");
            }

            // SEARCH PRODUCT
            else if(action.equals("checkproduct")){

                String productName =
                        request.getParameter("productName");

                out.println("<h2>Product Search</h2>");

                String sql =
                        "SELECT name, Category, quantity, discountedSellingPrice " +
                        "FROM products WHERE name = ?";

                PreparedStatement ps =
                        con.prepareStatement(sql);

                ps.setString(1, productName);

                ResultSet rs =
                        ps.executeQuery();

                if(rs.next()){

                    out.println("<table>");

                    out.println("<tr>");

                    out.println("<th>Name</th>");
                    out.println("<th>Category</th>");
                    out.println("<th>Quantity</th>");
                    out.println("<th>Price</th>");

                    out.println("</tr>");

                    out.println("<tr>");

                    out.println("<td>" +
                            rs.getString("name") +
                            "</td>");

                    out.println("<td>" +
                            rs.getString("Category") +
                            "</td>");

                    out.println("<td>" +
                            rs.getInt("quantity") +
                            "</td>");

                    out.println("<td>&#8377;" +
                            rs.getFloat("discountedSellingPrice") +
                            "</td>");

                    out.println("</tr>");

                    out.println("</table>");
                }

                else{

                    out.println("<h2>Product Not Found</h2>");
                }
            }

            out.println("<br>");

            out.println("<a href='index.jsp'>Back To Dashboard</a>");

            out.println("</body></html>");

            con.close();
        }

        catch(Exception e){

            out.println("<h2>Error : " +
                    e.getMessage() +
                    "</h2>");
        }
      
    }

    private void printHeader(PrintWriter out){

        out.println("<table>");

        out.println("<tr>");

        out.println("<th>Name</th>");
        out.println("<th>Category</th>");
        out.println("<th>Quantity</th>");

        out.println("</tr>");
    }
}