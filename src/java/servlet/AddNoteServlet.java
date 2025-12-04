package servlet;

import db.DBConnect;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AddNoteServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        int uid = (int) session.getAttribute("uid");

        String title=req.getParameter("title");
        String content=req.getParameter("content");

        try{
            Connection con = DBConnect.getConn();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO posts(user_id,title,content) VALUES(?,?,?)"
            );
            ps.setInt(1, uid);
            ps.setString(2, title);
            ps.setString(3, content);
            ps.executeUpdate();

            resp.sendRedirect("home.jsp");
        } catch(Exception e){ e.printStackTrace(); }
    }
}
