<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>

<%




	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null;
    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="04-30-2020";

	String mergeids="", jobtype="", title="", loc="", billrate="",msg="";
	int offcount=0;

    try{
        con = db.getConnection();
		if(company != null && company.equals("12344")) 
			ptst = con.prepareStatement("select top 15 job_title, count(*) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'  and job_title !=''  group by job_title order by count(*) desc");

		else
		ptst = con.prepareStatement("select top 10 job_title, count(*) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'  and job_title !=''  group by job_title order by count(*) desc");

		ptst1 = con.prepareStatement("select top 10 job_title ,positions from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'   order by positions desc");


	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		String title1="", openings1="";

		if(company != null && !company.equals("") ) { 

			rs =ptst.executeQuery();
			rs1 =ptst1.executeQuery();
			msg  = "<table class='table table-sm'><tr><th>Top Position Titles</th><th>Jobs with Most Openings</th></tr>";
			
			
			for (int i=0; i<10;  i++){
				obj = new JSONObject();
				if(rs.next()) {
					obj.put("topPos",rs.getString(1));
					obj.put("topPosCount",rs.getString(2));
				} else {
					obj.put("topPos","");
					obj.put("topPosCount","");
				}
				if(rs1.next()) {
					obj.put("mostOpen",rs1.getString(1));
					obj.put("mostOpenCount",rs1.getString(2));
				} else {
					obj.put("mostOpen","");
					obj.put("mostOpenCount","");
				}
				array.put(obj);
			}
			// msg += "<tr>";
			// if(rs.next())	msg += "<td>"+rs.getString(1)+"("+rs.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// if(rs1.next())	msg += "<td>"+rs1.getString(1)+"("+rs1.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// msg += "</tr>";	
			
			// msg += "<tr>";
			// if(rs.next())	msg += "<td>"+rs.getString(1)+"("+rs.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// if(rs1.next())	msg += "<td>"+rs1.getString(1)+"("+rs1.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// msg += "</tr>";	

			// msg += "<tr>";
			// if(rs.next())	msg += "<td>"+rs.getString(1)+"("+rs.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// if(rs1.next())	msg += "<td>"+rs1.getString(1)+"("+rs1.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// msg += "</tr>";	

			// msg += "<tr>";
			// if(rs.next())	msg += "<td>"+rs.getString(1)+"("+rs.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// if(rs1.next())	msg += "<td>"+rs1.getString(1)+"("+rs1.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// msg += "</tr>";	



			// msg += "<tr>";
			// if(rs.next())	msg += "<td>"+rs.getString(1)+"("+rs.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// if(rs1.next())	msg += "<td>"+rs1.getString(1)+"("+rs1.getString(2)+")</td>"; else msg += "<td>&nbsp;</td>";
			// msg += "</tr>";	

			// msg +="</table>";
			
			
		}

		 out.println(array);
	

%>
<%!
public String getPercentage(int tot, int val){

		DecimalFormat df = new DecimalFormat("###.00");
		double val1 =0.0;
		String value="";
		if(tot !=0 ) {
			val1 =  (double)(val * 100 )/tot;
			if(val1 == 0){
				value = "0";
			} else {
				value= df.format(val1);
			}
		}
		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	
	return value;
}
%>