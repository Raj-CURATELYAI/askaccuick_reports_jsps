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
	String msp_owner = request.getParameter("msp_owner");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="04-30-2020";

	String mergeids="", jobtype="", title="", loc="", billrate="", query="";
	int offcount=0;

	if(msp_owner != null && !msp_owner.equals("null") && !msp_owner.equals("")) query = "and j.user4_text in ('"+msp_owner.replaceAll("'","''").replaceAll("::","','")+"') ";
	// if(msp_owner != null && !msp_owner.equals("null") && !msp_owner.equals("")) query = "and j.user4_text='"+msp_owner.replaceAll("'","''")+"'";

    try{
        con = db.getConnection();
		System.out.println("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=14 and ismanual=0   " +query );

		ptst = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=14 and ismanual=0   " +query );

		ptst1 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, a1.status_dt) >= '8'  and  DATEPART(HOUR, a1.status_dt) < '10'  and a1.status=14 and ismanual=0   " +query );

		ptst2 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and  j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT,j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, a1.status_dt) >= '10'  and DATEPART(HOUR, a1.status_dt) < '12'  and a1.status=14 and ismanual=0   " +query );

		ptst3 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and  j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, a1.status_dt) >= '12'  and DATEPART(HOUR, a1.status_dt) <'14'  and a1.status=14 and ismanual=0   " +query );

		ptst4 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and  j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, a1.status_dt) >= '14'  and DATEPART(HOUR, a1.status_dt) <'16'  and a1.status=14 and ismanual=0   " +query );

		ptst5 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and  j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and DATEPART(HOUR, a1.status_dt) >= '16'  and DATEPART(HOUR, a1.status_dt) <'18'  and a1.status=14 and ismanual=0   " +query );


		ptst6 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and ( DATEPART(HOUR, a1.status_dt) >= '18' OR (DATEPART(HOUR, a1.status_dt) >= 0  and DATEPART(HOUR, a1.status_dt) < 8) )    and a1.status=14 and ismanual=0   " +query );

		

        
	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		int totjobs=0, jobs8=0, jobs10=0, jobs12=0, jobs14=0, jobs16=0, jobs18=0;

		if(company != null && !company.equals("") ) { 

			rs =ptst.executeQuery();
			if(rs.next()) totjobs =rs.getInt(1);

			rs =ptst1.executeQuery();
			if(rs.next()) jobs8 =rs.getInt(1);

			rs =ptst2.executeQuery();
			if(rs.next()) jobs10 =rs.getInt(1);

			rs =ptst3.executeQuery();
			if(rs.next()) jobs12 =rs.getInt(1);

			rs =ptst4.executeQuery();
			if(rs.next()) jobs14 =rs.getInt(1);

			rs =ptst5.executeQuery();
			if(rs.next()) jobs16 =rs.getInt(1);

			rs =ptst6.executeQuery();
			if(rs.next()) jobs18 =rs.getInt(1);

			//rs =ptst5.executeQuery();
			//if(rs.next()) jobs6 += rs.getInt(1);

			// obj = new JSONObject();
			// obj.put("name", "Total Jobs");
			// obj.put("count", totjobs);
			// array.put(obj);
			
			obj = new JSONObject();
			obj.put("name", "8AM to 10AM");
			obj.put("per", getPercentage(totjobs, jobs8));
			obj.put("count" , jobs8+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("name", "10AM to 12 PM");
			obj.put("per", getPercentage(totjobs, jobs10));
			obj.put("count" , jobs10+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("name", "12 PM to 2 PM");
			obj.put("per", getPercentage(totjobs, jobs12));
			obj.put("count" , jobs12+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("name", "2 PM to 4 PM");
			obj.put("per", getPercentage(totjobs, jobs14));
			obj.put("count" , jobs14+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("name", "4 PM to 6 PM");
			obj.put("per", getPercentage(totjobs, jobs16));
			obj.put("count" , jobs16+" / "+totjobs);
			array.put(obj);

			obj = new JSONObject();
			obj.put("name", "after 6 PM");
			obj.put("per", getPercentage(totjobs, jobs18));
			obj.put("count" , jobs18+" / "+totjobs);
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
		// System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	
	return value;
}
%>