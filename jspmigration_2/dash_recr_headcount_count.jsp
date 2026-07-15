<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*,java.net.*,Accuick.*"  %>
<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>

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
		String fullname = (String) session.getAttribute("fullname");


		String query=" active_contractor_latest_1 a   with (nolock)  where   a.status=1";
		String query1="", query2="", query3="";

		JSONObject obj = new JSONObject();
/*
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
*/
				query =" active_contractor_latest_1 a with (NOLOCK)  where a.status=1 and ( a.recr=? or a.accmanager=? )";

				DataBase db = DataBase.getInstance();
				Connection con = null;
				ResultSet rs = null;
				PreparedStatement ptst = null ;
				try{
//if(date1 != null  &&  date2 != null ) {
					con = db.getConnection();
					
					//System.out.println(query);
					
		System.out.println(	"select count(distinct activeid) from "+query);		
					ptst = con.prepareStatement("select count(distinct activeid) from "+query);
					ptst.setString(1,fullname);
					ptst.setString(2,fullname);
					rs =ptst.executeQuery();
					if(rs.next()) obj.put("count" ,rs.getString(1));
//}

				}catch(Exception e){System.out.println(e); }

				out.println(obj);
%>