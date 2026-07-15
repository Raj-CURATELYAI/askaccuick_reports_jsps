<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*,java.net.*,Accuick.*"  %>
<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>
<style type="text/css">
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid transparent;background-color:#9daabf;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303e}*{scrollbar-color:light;scrollbar-width:thin}*{font-family:Verdana, Arial, Helvetica, sans-serif;}th{font-size:11px; }td{font-size:10px; }
</style>
<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<%

		String jobType = request.getParameter("jobType");
		String Type = request.getParameter("Type");
		String clientids = request.getParameter("clientids");
		String billRate = request.getParameter("billRate");
		String accountOwner = request.getParameter("accountOwner");
		String date1 = request.getParameter("date1");
		String date2 = request.getParameter("date2");
		String placementType = request.getParameter("placementType");
		String userNames = request.getParameter("userNames");
		
		int count=1;

		String query=" active_contractor_latest_1 a   with (nolock)  where   a.status=1";
		String query1="", query2="", query3="";

		JSONObject obj = new JSONObject();

		if(billRate != null ) billRate = billRate.replaceAll("'","");
		if(Type != null ) Type = Type.replaceAll("'","");
		if(jobType != null ) jobType = jobType.replaceAll("'","");
		if(userNames != null && !userNames.equals("")) query1 += " and(  recr in ('"+userNames.replaceAll(",","','")+"') or accmanager in ('"+userNames.replaceAll(",","','")+"') ) ";

		if(placementType != null && !placementType.equals("")) query1 +=" and j.reference=a.jobid and jobdirecthire = "+jobType;

		if(jobType != null && !jobType.equals("")) query1 +=" and j.reference=a.jobid and jobdirecthire = "+jobType;
			if(Type != null && !Type.equals("")){
				
				for(String t : Type.split(",")) {
				if(t.equals("P") ) query2 +=" OR ( j.user1_logical=0 and  j.user3_logical=0 ) ";
				if(t.equals("R") ) query2 +=" OR j.user1_logical=1 ";
				if(t.equals("P2R")  ) query2 +=" OR  j.user3_logical=1 ";
				}
				
				if(query2.startsWith(" OR")) query2 =query2.substring(3);
				query1 +=" and j.reference=a.jobid and ( "+query2+ " ) ";
			}

	

			if(clientids != null && !clientids.equals("") && !clientids.equals("ALL") ) { query += " and a.compid in( "+ clientids +" )  "; query3 = " and a.compid in( "+ clientids +" )  ";}
	

	
				if(billRate != null && !billRate.equals("") ) {
						query2="";
					for(String t : billRate.split(",")) {

					if(t.equals("1")) query2 += " OR jobconttargbill < =30" ;
					if(t.equals("2")) query2 += " OR ( jobconttargbill >30 and  jobconttargbill <= 50 ) " ;
					if(t.equals("3")) query2 += " OR ( jobconttargbill >50 and jobconttargbill <= 70 )  " ;
					if(t.equals("4")) query2 += " OR  jobconttargbill >70  " ;
					}

					if(query2.startsWith(" OR")) query2 =query2.substring(3);
					query1 +=" and j.reference=a.jobid and ( "+query2+ " ) ";
				}

				if(!query1.equals("")) query =" active_contractor_latest_1 a  , jobs j with (nolock)  where  j.id=a.compid and  a.status=1" + query1 + " "+query3;
				
				DataBase db = DataBase.getInstance();
				Connection con = null;
				ResultSet rs = null;
				PreparedStatement ptst = null ;
				try{

					con = db.getConnection();
					
					out.println("<table class='table table-sm' id='candidateList' >");
					out.println("<thead><tr height=30><th></th><th nowrap >Position ID</th><th nowrap>Payroll Name</th><th nowrap>Client</th><th nowrap>Tax Term</th><th nowrap>JobTitle</th><th nowrap>Client JobID</th><th nowrap>Hire Date</th><th nowrap>Bill Rate</th><th nowrap>Pay Rate</th><th nowrap>Account Manager</th><th nowrap>Recruiter</th></tr></thead>");
					out.println("<tbody>");
System.out.println("select a.positionid ,a.payrollname,a.client,  a.taxterm,a.jobtitle,a.reqid, a.hiredate, a.billrate, a.payrate ,a.accmanager, a.recr from active_contractor_latest_1 a with (nolock) where activeid in (select distinct activeid from "+query+")");
					ptst = con.prepareStatement("select a.positionid ,a.payrollname,a.client,  a.taxterm,a.jobtitle,a.reqid, a.hiredate, a.billrate, a.payrate ,a.accmanager, a.recr from active_contractor_latest_1 a with (nolock) where activeid in (select distinct activeid from "+query+")");
					rs =ptst.executeQuery();
					while(rs.next()) out.println("<tr><td>"+ count++ +"</td><td>"+rs.getString(1)+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td><td nowrap>"+rs.getString(7)+"</td><td class='text-center'>"+rs.getString(8)+"</td><td class='text-center'>"+rs.getString(9)+"</td><td>"+rs.getString(10)+"</td><td>"+rs.getString(11)+"</td></tr>");
					


				}catch(Exception e){System.out.println(e); }

				out.println("</table>");
%>