package servlet;

import db.DBConnect;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteNoteServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id=Integer.parseInt(req.getParameter("id"));

        try{
            Connection con = DBConnect.getConn();
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM posts WHERE id=?"
            );
            ps.setInt(1, id);
            ps.executeUpdate();

            resp.sendRedirect("home.jsp");
        } catch(Exception e){ e.printStackTrace(); }
    }
}
