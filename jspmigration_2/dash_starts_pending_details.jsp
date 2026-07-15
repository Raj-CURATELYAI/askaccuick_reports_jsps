<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*,java.net.*,Accuick.*"  %>
<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>
<%@include file="../status.jsp" %>
<style type="text/css">
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid transparent;background-color:#9daabf;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303e}*{scrollbar-color:light;scrollbar-width:thin}*{font-family:Verdana, Arial, Helvetica, sans-serif;}th{font-size:11px; }td{font-size:10px; }
</style>
<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">

<%

	String Username = (String)session.getAttribute("Username");
	String Userid = (String) session.getAttribute("Userid");
	if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

		String jobType = request.getParameter("jobType");
		String Type = request.getParameter("Type");
		String clientids = request.getParameter("clientids");
		String billRate = request.getParameter("billRate");
		String accountOwner = request.getParameter("accountOwner");
		String date1 = request.getParameter("date1");
		String date2 = request.getParameter("date2");


		String query="", query2="";
		JSONObject obj = new JSONObject();
		int count=1;

		if(billRate != null ) billRate = billRate.replaceAll("'","");
		if(Type != null ) Type = Type.replaceAll("'","");
		if(jobType != null ) jobType = jobType.replaceAll("'","");

		if(jobType != null && !jobType.equals("")) query +=" and jobdirecthire = "+jobType;
			if(Type != null && !Type.equals("")){
				
				for(String t : Type.split(",")) {
				if(t.equals("P") ) query2 +=" OR ( j.user1_logical=0 and  j.user3_logical=0 ) ";
				if(t.equals("R") ) query2 +=" OR j.user1_logical=1 ";
				if(t.equals("P2R")  ) query2 +=" OR  j.user3_logical=1 ";
				}
				
				if(query2.startsWith(" OR")) query2 =query2.substring(3);
				query +=" and ( "+query2+ " ) ";
			}

	

			if(clientids != null && !clientids.equals("") && !clientids.equals("ALL") ) query += " and j.id in( "+ clientids +" ) ";
	

	
				if(billRate != null && !billRate.equals("") ) {
						query2="";
					for(String t : billRate.split(",")) {

					if(t.equals("1")) query2 += " OR jobconttargbill < =30" ;
					if(t.equals("2")) query2 += " OR ( jobconttargbill >30 and  jobconttargbill <= 50 ) " ;
					if(t.equals("3")) query2 += " OR ( jobconttargbill >50 and jobconttargbill <= 70 )  " ;
					if(t.equals("4")) query2 += " OR  jobconttargbill >70  " ;
					}

					if(query2.startsWith(" OR")) query2 =query2.substring(3);
					query +=" and ( "+query2+ " ) ";
				}
String jquery = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline' and compname != 'Cencora' and compname not like 'vali %' and compname not like 'test %' ";
				
				DataBase db = DataBase.getInstance();
				Connection con = null;
				ResultSet rs = null;
				PreparedStatement ptst = null ;
                
				try{

					con = db.getConnection();
					
					
					out.println("<table class='table table-sm table-striped' id='candidateList'>");
					out.println("<tr><th></th><th>Client JobID</th><th>Job</th><th >Client</th><th>Candidate</th><th>Status</th></tr>");

System.out.println("select jobid, req_number, job_title, compname , p.first +' '+p.last, a.status , a.candid, a.searchid  from test.dbo.accopenresumes a , jobs j  , people p , company c with(nolock)  where j.id=c.id and a.candid=p.cid and  a.jobid=j.reference and "+jquery+" and a.status=27 and j.status != '0: Canceled'  "+query +" order by a.modify_dt desc");
                    ptst = con.prepareStatement("select jobid, req_number, job_title, compname , p.first +' '+p.last, a.status , a.candid, a.searchid  from test.dbo.accopenresumes a , jobs j  , people p , company c with(nolock)  where j.id=c.id and a.candid=p.cid and  a.jobid=j.reference and "+jquery+" and a.status=27 and j.status != '0: Canceled'  "+query +" order by a.modify_dt desc ");
					rs =ptst.executeQuery();
					while(rs.next()){
							out.println("<tr height=25px>");
							out.println("<td>"+ count++ +"</td>");
							out.println("<td>"+rs.getString(2)+"</td>"); 
							out.println("<td> <a href='../JobsUpdate1.jsp?txtJobid="+rs.getString(1)+"' target='"+rs.getString(1)+"'>"+ rs.getString(1) +" - "+ rs.getString(3) +"</a></td>");
							out.println("<td>"+rs.getString(4)+"</td>");
							out.println("<td><a href='../../Accuick3/Candidate/Candidate.jsp?searchid="+rs.getString(8)+"&Userid="+Userid+"&jobid="+rs.getString(1)+"&Cid="+rs.getString(7)+"&Username="+Username+"' target='"+rs.getString(7)+"'>"+rs.getString(5)+"</a></td>");
							out.println("<td class='text-nowrap'>"+getStatus(rs.getString(6))+"</td>");
							out.println("</tr>");
						}


				}catch(Exception e){System.out.println(e); }

				out.println("</table>");
%>