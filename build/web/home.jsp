<%@ page import="db.DBConnect,java.sql.*" %>
<%@ page session="true" %>

<%
if (session.getAttribute("uid") == null) {
    response.sendRedirect("login.jsp");
}
%>

<link rel="stylesheet" href="assets/style.css">

<div class="container">
    <h2>Welcome, <%=session.getAttribute("uname")%></h2>

    <h3>Add a Note</h3>
    <form action="AddNoteServlet" method="post">
        <input type="text" name="title" placeholder="Title" required>
        <textarea name="content" placeholder="Content" required></textarea>
        <button type="submit">Add Note</button>
    </form>

    <h3>Your Notes</h3>
    <%
    int uid = (int)session.getAttribute("uid");
    Connection con = DBConnect.getConn();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM posts WHERE user_id=? ORDER BY id DESC");
    ps.setInt(1, uid);
    ResultSet rs = ps.executeQuery();
    while(rs.next()){
    %>

    <div style="padding:10px;border:1px solid #ccc;margin-bottom:15px;border-radius:10px;">
        <h4><%=rs.getString("title")%></h4>
        <p><%=rs.getString("content")%></p>
        <a href="DeleteNoteServlet?id=<%=rs.getInt("id")%>">Delete</a>
    </div>

    <% } %>
</div>
