<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%
	String jobid = request.getParameter("jobid");
	String status = request.getParameter("status");
	String username = request.getParameter("username");
	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null;
	String msg="";
	if(status == null || status.equals("null") || status.equals("")) status="1";
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	if(jobid != null ) {
		try{
			con = db.getConnection();
			if(status.equals("1"))
			ptst = con.prepareStatement("update jobs set expire=1 ,  status='0: Inactive' , lastmodified = '"+ sdf.format(new Date())+"' , modifiedby='"+ username +"'  where reference=?");
			if(status.equals("2")) ptst = con.prepareStatement("update jobs set expire=1 ,  status='Pipeline' , lastmodified = '"+ sdf.format(new Date())+"' , modifiedby='"+ username +"'  where reference=?");
			ptst.setString(1,jobid);
			ptst.executeUpdate();
			msg ="Success";
		}catch(Exception e){System.out.println(e); msg =e.getMessage();}
   
	}
	out.println(msg);

%>