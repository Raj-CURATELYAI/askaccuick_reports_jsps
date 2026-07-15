<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%
	
	

	
	String date1 = request.getParameter("date1");
	String date2 = request.getParameter("date2");
	String recr = request.getParameter("recr");
	
	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null;
    ResultSet rs = null;
	String output="", query="";

	try{
		if(date1 != null && date2 != null ) query ="CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, modifydt))) >= '"+date1+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, modifydt))) <= '"+date2+"'";
		if(recr != null && recr.length()>1 ) query += " and  createby in ("+recr+") ";
		
        con = db.getConnection();
		ptst = con.prepareStatement("select source, count(*)  from submission_details where source !='' and source is not null and  "+ query +"  group by source ");

		
	

		//out.println("<table width= 600px cellspacing=0 cellpadding=0>");
		if(date1 != null && date2 != null ){

			rs = ptst.executeQuery();
			while(rs.next()) out.println("<tr> <td>"+rs.getString(1)+"</td><td data-query="+ URLEncoder.encode(query) +">"+ rs.getString(2)+"</td></tr>");
		}
		//out.println("</table>");

		}catch(Exception e){System.out.println(e); }
	%>