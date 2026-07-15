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
	String pass24 = request.getParameter("pass24");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="04-30-2020";

	String mergeids="", jobtype="", title="", loc="", billrate="", query="", status_dt="", status_dt1="", statusid="";
	int offcount=0;

	if(msp_owner != null && !msp_owner.equals("null") && !msp_owner.equals("")) query = "and j.user4_text in ('"+msp_owner.replaceAll("'","''").replaceAll("::","','")+"') ";

	if(pass24 != null && pass24.equals("below24")) query += " and statusid in (select statusid from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  status_dt  <=  DATEADD(hour, 36,j.dateenter) and a1.status=11 " +query+" ) ";

	if(pass24 != null && pass24.equals("above24")) query += " and statusid in (select statusid from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  status_dt  >  DATEADD(day, 1,j.dateenter) and a1.status=11 " +query+" ) ";


    try{
        con = db.getConnection();

		System.out.println("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and a1.status=14 and ismanual=0   " +query );
		
		//ptst = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and a1.status=14 and ismanual=0   " +query );

		ptst = con.prepareStatement("select statusid,status_dt from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=14 and ismanual=0   " +query );

		ptst1 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and  status_dt  <=  DATEADD(day, 1,j.dateenter) and a1.status=14 and ismanual=0   " +query );

		ptst2 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and  status_dt  <=  DATEADD(day, 2,j.dateenter) and a1.status=14 and ismanual=0   " +query );

		ptst3 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and  status_dt  <=  DATEADD(day, 3,j.dateenter) and a1.status=14  and ismanual=0   " +query );


		ptst4 = con.prepareStatement("select count(statusid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.id=a1.statusid and a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, a1.status_dt))) <= '"+date1+"' and  status_dt  >  DATEADD(day, 3,j.dateenter) and a1.status=14 and ismanual=0   " +query );

		ptst5 = con.prepareStatement("select status_dt from test.dbo.accstatuslog where statusid=? and status=11  ");


		

		

        
	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		int totjobs=0, jobs24=0, jobs48=0, jobs72=0, jobs96=0 , days=0;

		if(company != null && !company.equals("") ) { 

			rs =ptst.executeQuery();
			while(rs.next()){
				totjobs++;
				statusid= rs.getString(1);
				status_dt =rs.getString(2);

				ptst5.setString(1,statusid);
				rs1 =ptst5.executeQuery();
				if(rs1.next()) status_dt1 =rs1.getString(1);

				days = getDays(status_dt1,status_dt);
				if(days == 0 || days==1) jobs24++; else
				if(days == 2) jobs48++; else
				if(days == 3) jobs72++; else 
				if(days > 3) jobs96++; else jobs96++;
//System.out.println("status_dt --> "+status_dt +" status_dt1 --> "+ status_dt1+ "days --> "+days);
				

			}

			/*rs =ptst.executeQuery();
			if(rs.next()) totjobs =rs.getInt(1);

			rs =ptst1.executeQuery();
			if(rs.next()) jobs24 =rs.getInt(1);

			rs =ptst2.executeQuery();
			if(rs.next()) jobs48 = (rs.getInt(1) - jobs24 );

			rs =ptst3.executeQuery();
			if(rs.next()) jobs72 = ( rs.getInt(1) - jobs24 - jobs48 );

			rs =ptst4.executeQuery();
			if(rs.next()) jobs96 =rs.getInt(1);
			*/

			

			// obj = new JSONObject();
			// obj.put("count", totjobs);
			// obj.put("name", "Total");
			// array.put(obj);
			
			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs24));
			obj.put("count" , jobs24+" / "+totjobs);
			obj.put("name", "within 24hrs of sub");
			array.put(obj);

			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs48));
			obj.put("count" , jobs48+" / "+totjobs);
			obj.put("name", "from 24 to 48 hrs of sub");
			array.put(obj);

			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs72));
			obj.put("count" , jobs72+" / "+totjobs);
			obj.put("name", "from 48 to 72 hrs of sub");
			array.put(obj);

			obj = new JSONObject();
			obj.put("per", getPercentage(totjobs, jobs96));
			obj.put("count" , jobs96+" / "+totjobs);
			obj.put("name", "after 72 hrs of sub");
			array.put(obj);

			

		}

		 out.println(array);
	

%>
<%!

public int getDays(String  date1, String  date2) {

	Date d1 = null, d2=null;
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	

    int daysdiff = 0;
	try{

			d1 =sdf.parse(date1);
			d2 =sdf.parse(date2);
			/*long diff = d2.getTime() - d1.getTime();
			long diffDays = diff / (24 * 60 * 60 * 1000) + 1;
			daysdiff = (int) diffDays;
			*/

			  Calendar cal1 = Calendar.getInstance();
    Calendar cal2 = Calendar.getInstance();
    cal1.setTime(d1);
    cal2.setTime(d2);

  
    while (cal1.before(cal2)) {
        if ((Calendar.SATURDAY != cal1.get(Calendar.DAY_OF_WEEK))
           &&(Calendar.SUNDAY != cal1.get(Calendar.DAY_OF_WEEK))) {
            daysdiff++;
        }
        cal1.add(Calendar.DATE,1);
    }
  

	}catch(Exception e){System.out.println(e); }

    return daysdiff;
}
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