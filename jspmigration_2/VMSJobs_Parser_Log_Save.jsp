<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<%
	String logids = request.getParameter("logids");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null;
	String msg="";
	try{
		con = db.getConnection();
		if(logids != null ) {
			

			ptst = con.prepareStatement("update outlook_log set status=1 , message='Resolved' where logid in ("+ logids +")");
			ptst.executeUpdate();
			msg = "Success";
		}
	}catch(Exception e){System.out.println(e); }

	out.println(msg);

%>