<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>

<%
	
	String role = request.getParameter("role");
	String role_user = request.getParameter("role_user");
	String action = request.getParameter("action");

	String date =request.getParameter("date");
	String fromDate = request.getParameter("fromDate");
	String toDate = request.getParameter("toDate");
	String userid = request.getParameter("userid");
	
	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null, ptst4=null;
    ResultSet rs = null,rs1=null,rs2=null;
	String output="", query="";

    try{
        con = db.getConnection();

		if(action != null && action.equals("onlyRecruiter") ){

			ptst = con.prepareStatement("select mhusers_id, fullname from mhusers m, userpermissions u where deleteflag=0 and  m.mhusers_id='"+userid+"'");
			rs= ptst.executeQuery();
			if(rs.next()) {
				out.println("<option value='"+rs.getString(1)+"' selected>"+rs.getString(2) +"</option>");
			}

		}
		if(action != null && action.equals("recruiter") ){

			if(role.equals("VP")) query = " and  vp='"+role_user+"' ";
			if(role.equals("D") || role.equals("DD") || role.equals("SD")) query = " and director='"+role_user+"' ";
			if(role.equals("M") || role.equals("RM") || role.equals("SM") || role.equals("DM") ) query = " and  manager='"+role_user+"'  ";
			if(role.equals("TL")) query = " and branch='"+role_user+"' ";
			ptst = con.prepareStatement("select mhusers_id, fullname from mhusers m, userpermissions u where deleteflag=0 and  m.mhusers_id=u.userid "+query+" order by fullname");
			rs= ptst.executeQuery();
			while(rs.next()) out.println("<option value='"+rs.getString(1)+"'>"+rs.getString(2) +"</option>");

		}// end if action recruiter
		if(action != null && action.equals("role") ){
			if(role.equals("VP")) query = " and role='VP' ";
			if(role.equals("D")) query = " and role in ('DD','SD') ";
			if(role.equals("M")) query = " and role in ('SM','DM','RM') ";
			if(role.equals("TL")) query = " and role='TL' ";
			ptst = con.prepareStatement("select username, fullname,mhusers_id from mhusers m, userpermissions u where deleteflag=0 and m.mhusers_id=u.userid "+query+" order by fullname");
			rs= ptst.executeQuery();
			while(rs.next()) out.println("<option data-id='"+rs.getString(3)+"' value='"+rs.getString(1)+"'>"+rs.getString(2) +"</option>");

		} // end if action role

		if(action != null && action.equals("callreport") ){
			out.println("<div class=\"row m-0\">");
			out.println("<div class=\"col-12\" id='reports'>");
			

			
			
			Calendar cal = Calendar.getInstance();
		    cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
			DateFormat df = new SimpleDateFormat("MM/dd");
			DateFormat df1 = new SimpleDateFormat("MM-dd-yyyy");
			DateFormat df2 = new SimpleDateFormat("yyyy-MM-dd");
			DateFormat df3 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
			DateFormat year = new SimpleDateFormat("yyyy");
			DateFormat mmyear = new SimpleDateFormat("yyyy-MM");

			

			String date1="",date2="";
			String datequery="",datequery1="";

			if(date!=null && date.equals("TD")) {
				datequery =  " and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt)))= '"+ df2.format(new Date())+"'";
				datequery1 =  " and  hiredate = '"+ df2.format(new Date())+"'";
				date1 = df2.format(new Date());
				date2 ="";
			}
			if(date!=null && date.equals("YD")) {
					Calendar cal1 = Calendar.getInstance();
					cal1.add(Calendar.DATE, -1);
					datequery =  " and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt)))= '"+ df2.format(cal1.getTime())+"'";
					datequery1 =  " and  hiredate= '"+ df2.format(cal1.getTime())+"'";
					//list.add(df2.format(cal1.getTime()));
					date1 = df2.format(cal1.getTime());
			}
			if(date!=null && date.equals("TW")){
					Calendar c = Calendar.getInstance();
					c.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
					date1 = df2.format(c.getTime());
					c.add(Calendar.DATE, 6);
					date2 = df2.format(c.getTime());
					//list = getDates(date1,date2);
					datequery = " and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+date1+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+date2+"'";

					datequery1 = " and hiredate >= '"+date1+"' and hiredate <= '"+date2+"'";

					date2 = " - "+ date2;
			}

			if(date!=null && date.equals("LW")){
					cal = Calendar.getInstance();
					cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
					cal.add(Calendar.DAY_OF_WEEK, -7);
					date1 = df2.format(cal.getTime());
					

					cal = Calendar.getInstance();
					cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
					date2 = df2.format(cal.getTime());
					
						//list = getDates(date1,date2);

					datequery = " and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+date1+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+date2+"'";
					datequery1 = " and hiredate >= '"+date1+"' and hiredate <= '"+date2+"'";

					date2 = " - "+ date2;
			}
			if(date!=null && date.equals("btwDates")) 	{	
				datequery =" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+fromDate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+toDate+"'";

				datequery1 = " and hiredate >= '"+fromDate+"' and hiredate <= '"+toDate+"'";
			}
			// list = getDates(date1,date2);	

			
				//out.println("<tr height=25px><th colspan=9>Date: "+df1.format(new Date())+"</th></tr>");
				//System.out.println("select distinct userid, username, ext from callreport_india_detailed where userid in ("+userid+") order by username");

				//ptst3 = con.prepareStatement("select * from active_contractor_latest where recr=? "+datequery1);
				int istot=0, cstot=0, intot=0, fhtot=0, crtot=0,ibtot=0,oftot=0,ootot=0,sttot=0;




				out.println("<div class='col-12 font-weight-bold'>Date : <span id='datesSele'> "+date1 + date2+" </span></div>");
            	out.println("<table class='table table-sm tablesorter' id='myTable'>");
				out.println("<thead><tr><th>Name</th><th>Internal Submission</th><th>Client Submission</th><th>Forward HM</th><th>Client Reject</th><th>Interviews</th><th>Interview Backouts</th><th>Offers</th><th>Offer Fallout</th><th>Starts</th></tr></thead>");

				ptst = con.prepareStatement("select mhusers_id, fullname from mhusers where mhusers_id in ("+userid+") order by fullname");
				rs1 =ptst.executeQuery();
				while(rs1.next()) {

					ptst2 = con.prepareStatement("select count(a1.empid) from test.dbo.accstatuslog a1 with (nolock), test.dbo.accopenresumes a with (nolock) where a.id=a1.statusid and  a1.status=? and a1.empid="+rs1.getString(1) +" "+ datequery);
			
					out.println("<tr>");
			
					out.println("<td>&nbsp;&nbsp;"+rs1.getString("fullname")+"</td>");

					ptst2.setString(1,"8");
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , 8,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						istot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");
					
					ptst2.setString(1,"11");
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , 11,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						cstot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");

					ptst2.setString(1,"14");
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , 14 ,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						fhtot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");

					ptst2.setString(1,"19");
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , 19 ,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						crtot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");

					ptst2 = con.prepareStatement("select count(a1.empid) from test.dbo.accstatuslog a1 with (nolock), test.dbo.accopenresumes a with (nolock) where a.id=a1.statusid and  a1.status in (20) and a1.empid="+rs1.getString(1) +" "+ datequery);	
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , '20' ,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						
						intot += rs.getInt(1);
					}

					else out.println("<td>&nbsp;</td>");

					ptst2 = con.prepareStatement("select count(a1.empid) from test.dbo.accstatuslog a1 with (nolock), test.dbo.accopenresumes a with (nolock) where a.id=a1.statusid and  a1.status=22 and a1.empid="+rs1.getString(1) +" "+ datequery);	
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , '22','"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						ibtot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");
//System.out.println("select count(empid) from test.dbo.accstatuslog where  status in (13,26) and empid="+rs1.getString(1) +" "+ datequery);
					ptst2 = con.prepareStatement("select count(a1.empid) from test.dbo.accstatuslog a1 with (nolock), test.dbo.accopenresumes a with (nolock) where a.id=a1.statusid and  a1.status in (13,26) and a1.empid="+rs1.getString(1) +" "+ datequery);	
					rs =ptst2.executeQuery();
					if(rs.next()) {							
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , '13,26' ,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						oftot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");

					ptst2 = con.prepareStatement("select count(a1.empid) from test.dbo.accstatuslog a1 with (nolock), test.dbo.accopenresumes a with (nolock) where a.id=a1.statusid and  a1.status in (16,29) and a1.empid="+rs1.getString(1) +" "+ datequery);	
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , '16,29','"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						ootot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");

					ptst2 = con.prepareStatement("select count(a1.empid) from test.dbo.accstatuslog a1 with (nolock), test.dbo.accopenresumes a with (nolock) where a.id=a1.statusid and  a1.status=23 and a1.empid="+rs1.getString(1) +" "+ datequery);	
					rs =ptst2.executeQuery();
					if(rs.next())	{						
						out.println("<td><button onclick=\"openTotal('"+rs1.getString(1) +"' , 23,'"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
						sttot += rs.getInt(1);
					}
					else out.println("<td>&nbsp;</td>");

					

					out.println("</tr>");

				}	// end rs1			

				out.println("<tr><th>&nbsp;</th><td>"+ istot +"</td><td>"+ cstot +"</td><td>"+fhtot+"</td><td>"+ crtot +"</td><td>"+ intot +"</td><td>"+ibtot+"</td><td>"+oftot+"</td><td>"+ootot+"</td><td>"+sttot+"</td></tr>");

            	out.println("</table>");
			
			

		} // end if call_report

	}catch(Exception e){System.out.println(e); }
%>

<%!

public String getFormat(Double val) {
	DecimalFormat df = new DecimalFormat("###0.00");
	String value="0";
	try{
		if(val.isNaN() == false) value = df.format(val);
	}catch(Exception e){System.out.println(e); }
	//System.out.println("val --> "+ val +" value --> "+ value);
	return value;

}

public String GM(String name, PreparedStatement ptst3){
	double gm=0.0;
	ResultSet rs =null;
		try{
				ptst3.setString(1,name);
				rs= ptst3.executeQuery();
				while(rs.next()) gm += getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
		}catch(Exception e){System.out.println(e); }
		
	return getFormat(gm);
}
public  Double getGM(String billrate, String payrate, String compid , String taxterm ){
	Double value=0.0;
		String vms = getVMSFee(compid);
		//System.out.println("vms --> " +vms);
		double burden = 0.0, adbillrate=0.0;

		DecimalFormat df = new DecimalFormat("###0.00");
		//df.setMaximumFractionDigits(2);
		
		System.out.println("billrate --> "+ billrate +" payrate --> "+ payrate);

		if(!billrate.equals("") && !payrate.equals("") && !billrate.equals("0") && !payrate.equals("0")) {

		if(vms.equals("")) vms="0";
		if(!vms.equals("") && !billrate.equals("") && !payrate.equals("0") ) {

			if(taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.20;
			if(taxterm.equals("C2C")) burden = Double.parseDouble(payrate)*1.05;

			if(compid.equals("9626") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.15;
			if(compid.equals("9581") && taxterm.equals("W2")) burden = Double.parseDouble(payrate)*1.45;

		//	vms =  getDecimal(100/(100 -  Double.parseDouble(vms)));

		vms =  getDecimal1( (100 +  Double.parseDouble(vms))/100 );
			

			adbillrate  =  Double.parseDouble(billrate) / Double.parseDouble(vms);


			value =   adbillrate   - burden  ; 
			
			if(String.valueOf(value).startsWith("-")) value=0.0;
			
		}
		}// end if billrate payrate

	return value;
}
public String getDecimal(Double d){
	String val = String.valueOf(d);
	System.out.println("val --> "+ val);
	int start=0,end=0;
	start = val.indexOf(".");
	if(start != -1 && !val.equals("1.0")){
		try{
			val = val.substring(0,start+4);
		}catch(Exception e){System.out.println(e); }
	}
	return val;
}

public String getDecimal1(Double d){
	String val = String.valueOf(d);
	int start=0,end=0;
	start = val.indexOf(".");
	if(start != -1){
		try{
			val = val.substring(0,start+5);
		}catch(Exception e){System.out.println(e); }
	}
	return val;
}
public   String getVMSFee(String client){
		String value="";
		if(client.equals("9399")) value="0";
		if(client.equals("3146")) value="2.25";
		if(client.equals("10068")) value="0";
		if(client.equals("12544")) value="3.314";
		if(client.equals("11680")) value="2.75";
		if(client.equals("10276")) value="1.99";
		if(client.equals("9626")) value="2";
		if(client.equals("12363")) value="3.25";
		if(client.equals("12235")) value="3";
		if(client.equals("12238")) value="2.65";
		if(client.equals("12338")) value="3.5";
		if(client.equals("12812")) value="3";
		if(client.equals("12956")) value="3";
		
		if(client.equals("3404")) value="2.25";
		if(client.equals("12520")) value="5";
		if(client.equals("3390")) value="3.5";
		if(client.equals("12150")) value="3.5";

		if(client.equals("11846")) value="0";
		
		if(client.equals("12509")) value="2.5";
		if(client.equals("9957")) value="2.90";
		if(client.equals("12508")) value="2.70";
		if(client.equals("12366")) value="2.70";
		
		if(client.equals("12244")) value="0";
									
		if(client.equals("790")) value="3";
		if(client.equals("10061")) value="3";
		if(client.equals("12496")) value="5";
		if(client.equals("1069")) value="0";
		if(client.equals("610")) value="0";
		if(client.equals("10812")) value="1.99";
		if(client.equals("10594")) value="0";				
		if(client.equals("12247")) value="2.25";
		
		if(client.equals("9581")) value="0";
		
		if(client.equals("10583")) value="2.40";				
		if(client.equals("12345")) value="0";				
		if(client.equals("9597")) value="2.80";				
		if(client.equals("12341")) value="1.99";
		
		//if(client.equals("KRG Technologies Inc")) value="12345";
		

		if(client.equals("12152")) value="3";
		if(client.equals("12368")) value="1.55";
		if(client.equals("1906")) value="2.25";
		if(client.equals("10307")) value="2";
		if(client.equals("10765")) value="2.50";
		if(client.equals("12380")) value="3.85";
		if(client.equals("12343")) value="3.31";
		if(client.equals("12348")) value="3.0";
		if(client.equals("12355")) value="1.95";

		if(client.equals("9393")) value="34";
		if(client.equals("12000")) value="3.90";
		if(client.equals("12470")) value="3";
		if(client.equals("12349")) value="3";
		if(client.equals("10459")) value="3";
		if(client.equals("12351")) value="0";
		if(client.equals("11936")) value="3";
		if(client.equals("12502")) value="1.95";
		if(client.equals("11358")) value="2.00";
		if(client.equals("12242")) value="4.00";
		if(client.equals("11717")) value="0.00";
		if(client.equals("12335")) value="3.95";
		//if(client.equals("Willis Towers Watson")) value="11617";
		if(client.equals("11356")) value="3.00";
		if(client.equals("11866")) value="3.75";
		return value;
	}
%>