<%@ page import="java.util.*,java.io.*,java.sql.*,java.util.Date,java.text.*,java.net.*,Accuick.*"  %>
<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>
<%@ include file="../Reports/vmsfee.jsp" %> 

<%

		String jobType = request.getParameter("jobType");
		String Type = request.getParameter("Type");
		String clientids = request.getParameter("clientids");
		String billRate = request.getParameter("billRate");
		String accountOwner = request.getParameter("accountOwner");
		String date1 = request.getParameter("date1");
		String date2 = request.getParameter("date2");
		String userNames = request.getParameter("userNames");
		String fullname = (String) session.getAttribute("fullname");


		String query=" active_contractor_latest_1 a   with (nolock)  where   a.status=1";
		JSONObject obj = new JSONObject();
        String query1="", query2="", query3="";

        Double total_gm=0.0;

		if(billRate != null ) billRate = billRate.replaceAll("'","");
		if(Type != null ) Type = Type.replaceAll("'","");
		if(jobType != null ) jobType = jobType.replaceAll("'","");

		if(jobType != null && !jobType.equals("")) query1 +="and j.reference=a.jobid and jobdirecthire = "+jobType;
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

				query =" active_contractor_latest_1 a where a.status=1 and ( a.recr=? or a.accmanager=? )";
				
				DataBase db = DataBase.getInstance();
				Connection con = null;
				ResultSet rs = null;
				PreparedStatement ptst = null, ptst3=null ;
				try{

					con = db.getConnection();
					
					//System.out.println("select a.billrate, a.payrate, a.compid, a.taxterm from "+query);

					//ptst = con.prepareStatement("select a.billrate, a.payrate, a.compid, a.taxterm from "+query);
					ptst = con.prepareStatement("select a.positionid ,a.payrollname, a.compid from "+query);

					ptst3 =con.prepareStatement("select  gross , billrate,payrate from active_contractor_revgm where positionid=? and name=? and clientid=?  order by we_date desc");

					ptst.setString(1,fullname);
					ptst.setString(2,fullname);
					rs =ptst.executeQuery();
					while(rs.next()) {
                    
                    //total_gm += getGM(rs.getString(1),rs.getString(2),rs.getString(3),rs.getString(4));
					total_gm += getGM(ptst3,rs.getString(1),rs.getString(2),rs.getString(3));
                    }
                    
                    
                    obj.put("count" ,getFormat(total_gm));


				}catch(Exception e){System.out.println(e); }

				out.println(obj);
%>
<%!

public Double getGM(PreparedStatement ptst3 , String positionid, String name , String clientid){
	Double val=0.0;
	ResultSet rs= null;
	try{
		ptst3.setString(1,positionid);
		ptst3.setString(2,name);
		ptst3.setString(3,clientid);
		rs = ptst3.executeQuery();
		if(rs.next()) val = rs.getDouble(1);
	}catch(Exception e){System.out.println(e); }

	return val;
}

public String getFormat(Double val) {
	DecimalFormat df = new DecimalFormat("###0.00");
	String value="0";
	try{
		if(val.isNaN() == false) value = df.format(val);
	}catch(Exception e){System.out.println(e); }
//System.out.println("val --> "+ val +" value --> "+ value);
	return value;

}
public String getDate(String date){
	String value=date;
		
		if(value.indexOf("1900") != -1) value="";

	return value;
}

%>