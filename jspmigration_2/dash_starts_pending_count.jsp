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


		String query="", query2="";
		JSONObject obj = new JSONObject();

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

				String jquery = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline'  and compname != 'Cencora' and compname not like 'vali %' and compname not like 'test %' ";

				DataBase db = DataBase.getInstance();
				Connection con = null;
				ResultSet rs = null;
				PreparedStatement ptst = null ;
                int count=0;
				try{
if(date1 != null  &&  date2 != null ) {
					con = db.getConnection();
					
					


                    ptst = con.prepareStatement("select count( a.id ) from   jobs j , test.dbo.accopenresumes a with (nolock) , company c where c.id=j.id and  a.jobid=j.reference and "+jquery+" and a.status=27 and j.status != '0: Canceled' "+query );
					rs =ptst.executeQuery();
					if(rs.next()) count = rs.getInt(1);
                    
                     obj.put("count" ,String.valueOf(count));
}

				}catch(Exception e){System.out.println(e); }

				out.println(obj);
%>