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

	String mergeids="", jobtype="", title="", loc="", billrate="";
	int offcount=0;

    try{
        con = db.getConnection();
		
		ptst = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'   ");

//System.out.println("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, j.dateenter) >= '08'  and  DATEPART(HOUR, j.dateenter) < '12'  ");
		ptst1 = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, j.dateenter) >= '8'  and  DATEPART(HOUR, j.dateenter) < '12'  ");

		ptst2 = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, j.dateenter) >= '12'  and DATEPART(HOUR, j.dateenter) < '15'  ");

		ptst3 = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, j.dateenter) >= '15'  and DATEPART(HOUR, j.dateenter) <'18'  ");

		ptst4 = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and ( DATEPART(HOUR, j.dateenter)>=18 OR (DATEPART(HOUR, j.dateenter) >= 0  and DATEPART(HOUR, j.dateenter) < 8) )    ");

		//ptst5 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, j.dateenter) >=0   and DATEPART(HOUR, j.dateenter) < '8'    ");

        
	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		int totjobs=0, jobs8=0, jobs12=0, jobs3=0, jobs6=0;

		if(company != null && !company.equals("") ) { 

			rs =ptst.executeQuery();
			if(rs.next()) totjobs =rs.getInt(1);

			rs =ptst1.executeQuery();
			if(rs.next()) jobs8 =rs.getInt(1);

			rs =ptst2.executeQuery();
			if(rs.next()) jobs12 =rs.getInt(1);

			rs =ptst3.executeQuery();
			if(rs.next()) jobs3 =rs.getInt(1);

			rs =ptst4.executeQuery();
			if(rs.next()) jobs6 =rs.getInt(1);
			//rs =ptst5.executeQuery();
			//if(rs.next()) jobs6 += rs.getInt(1);

			// obj = new JSONObject();
			// obj.put("total", "Total Jobs");
			// obj.put("count", totjobs);
			// array.put(obj);
			
			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs8));
			obj.put("name", "8AM and 12 PM");
			obj.put("count" , jobs8+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs12));
			obj.put("name", "12PM and 3 PM");
			obj.put("count" , jobs12+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs3));
			obj.put("name", "3 PM and 6 PM");
			obj.put("count" , jobs3+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs6));
			obj.put("name", "6 PM and 8 AM");
			obj.put("count" , jobs6+" / "+totjobs);
			array.put(obj);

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