<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<%@ page import="org.json.JSONArray, org.json.JSONObject,java.text.*" %>

<%




	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null;
    ResultSet rs = null,rs1=null,rs2=null, rs3=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="04-30-2020";

	String jobid="", statusid="";


    try{
        con = db.getConnection();
		
		ptst = con.prepareStatement("select distinct jobid from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and positions=1 and j.status != '0: Canceled'  and  a.id = a1.statusid and a1.status=11 ");

		ptst1 = con.prepareStatement("select a.id, a1.status_dt  from  test.dbo.accopenresumes a, test.dbo.accstatuslog a1 where a.id = a1.statusid and a1.status=11 and a.jobid=? and a1.status_dt in (select min( a1.status_dt) from  test.dbo.accopenresumes a, test.dbo.accstatuslog a1 where a.id = a1.statusid and a1.status=11 and a.jobid=?)"); 

		ptst2 = con.prepareStatement("select statusid from test.dbo.accstatuslog where statusid=? and status in (14,13,20,23,27,26,19)");	

		ptst4 = con.prepareStatement("select statusid from test.dbo.accstatuslog a1 , test.dbo.accopenresumes a, jobs j where j.reference=a.jobid and a.jobid=? and a.id=a1.statusid and  statusid != ? and a1.status in(14,13,20,23,27,26,19)");

		ptst3 = con.prepareStatement("select count(distinct jobid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.jobid=j.reference and  j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and positions=1 and j.status != '0: Canceled' and a.id = a1.statusid and a1.status in(14,13,20,23,27,26,19) ");

		ptst5 = con.prepareStatement("select count(distinct jobid) from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.jobid=j.reference and  j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and positions=1 and j.status != '0: Canceled' and a.id = a1.statusid and a1.status=11 ");

		ptst6 = con.prepareStatement("select distinct jobid from jobs j , test.dbo.accopenresumes a, test.dbo.accstatuslog a1  where a.jobid=j.reference and j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and positions=1 and j.status != '0: Canceled' and a.id = a1.statusid and a1.status=11 ");


	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		int jobs1st=0,  jobsmult=0, jobs2nd=0, totjobs=0;

		if(company != null && !company.equals("") ) { 


			rs =ptst3.executeQuery();
			if(rs.next()) jobsmult = rs.getInt(1);

			rs =ptst5.executeQuery();
			if(rs.next()) totjobs = rs.getInt(1);

		/*	rs =ptst6.executeQuery();
			
			while(rs.next()){
					jobid =rs.getString(1);

					ptst1.setString(1,jobid);
					ptst1.setString(2,jobid);
					rs1 =ptst1.executeQuery();
					while(rs1.next()){
						
							statusid = rs1.getString(1);
							ptst2.setString(1, statusid);
							ptst2.setString(2, "14");
							rs2 =ptst2.executeQuery();
							if(rs2.next()) {//jobs1st++;
							}
													
	
					}
			}*/



			rs =ptst.executeQuery();
			
			while(rs.next()){
				jobid =rs.getString(1);

				ptst1.setString(1,jobid);
				ptst1.setString(2,jobid);
				rs1 =ptst1.executeQuery();
				while(rs1.next()){
					
					statusid = rs1.getString(1);
					ptst2.setString(1, statusid);
					//ptst2.setString(2, "14");
					rs2 =ptst2.executeQuery();
					if(rs2.next() == false) {
						ptst4.setString(1,jobid);
						ptst4.setString(2,statusid);
						//ptst4.setString(3, "14");
						rs3 =ptst4.executeQuery();
						if(rs3.next()) jobs2nd++;
					}else{
						ptst4.setString(1,jobid);
						ptst4.setString(2,statusid);
						//ptst4.setString(3, "14");
						rs3 =ptst4.executeQuery();
						//if(rs3.next()) jobsmult++;
						//else jobs1st++;
						if(rs3.next() == false) jobs1st++;
					}

				}
			}
			
			
		}
		
		obj = new JSONObject();
		obj.put("per",getPercentage(totjobs, (totjobs-jobsmult)));
		obj.put("name", "jobs with zero shortlisted");
		obj.put("count", (totjobs-jobsmult)+"/"+totjobs);
		obj.put("toPass", "jobs1st");
		array.put(obj);

		obj = new JSONObject();
		obj.put("per",getPercentage(totjobs, jobs1st));
		obj.put("name", "jobs only 1st sub shortlisted");
		obj.put("count", jobs1st+"/"+totjobs);
		obj.put("toPass", "jobs1st");
		array.put(obj);

		obj = new JSONObject();
		obj.put("per",getPercentage(totjobs, (jobsmult-jobs1st-jobs2nd)));
		obj.put("name", "jobs multiple subs shortlisted");
		obj.put("count", (jobsmult-jobs1st-jobs2nd)+"/"+totjobs);
		obj.put("toPass", "jobsmult");
		array.put(obj);

		obj = new JSONObject();
		obj.put("per",getPercentage(totjobs, jobs2nd));
		obj.put("name", "jobs only 2nd sub shortlisted");
		obj.put("count", jobs2nd+"/"+totjobs);
		obj.put("toPass", "jobs2nd");
		array.put(obj);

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