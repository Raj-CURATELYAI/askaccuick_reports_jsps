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
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null, ptst4=null,ptst5=null;
	CallableStatement cs = null;
    ResultSet rs = null,rs1=null,rs2=null, rs3=null;
	String output="", query="", ext="";

    try{
        con = db.getConnection();

		if(action != null && action.equals("recruiter") ){

			if(role.equals("VP")) query = " and  vp='"+role_user+"' ";
			if(role.equals("DD") || role.equals("SD")) query = " and director='"+role_user+"' ";
			if(role.equals("RM") || role.equals("SM") || role.equals("DM") || role.equals("M") ) query = " and  manager='"+role_user+"'  ";
			if(role.equals("TL")) query = " and branch='"+role_user+"' ";

			//out.println("select mhusers_id, fullname from mhusers m, userpermissions u where deleteflag=0 and  m.mhusers_id=u.userid "+query+" order by fullname");
			ptst = con.prepareStatement("select mhusers_id, fullname from mhusers m, userpermissions u where deleteflag=0 and m.mhusers_id=u.userid "+query+" order by fullname");
			rs= ptst.executeQuery();
			while(rs.next()) out.println("<option value='"+rs.getString(1)+"'>"+rs.getString(2) +"</option>");

		}// end if action recruiter
		if(action != null && action.equals("role") ){
			// if(role.equals("VP")) query = " and role='VP' ";
			// if(role.equals("D") || role.equals("DD") || role.equals("SD")) query = " and director='"+role_user+"' ";
			// if(role.equals("M") || role.equals("RM") || role.equals("SM") || role.equals("DM") ) query = " and  manager='"+role_user+"'  ";
			// if(role.equals("TL")) query = " and role='TL' ";

			if(role.equals("VP")) query = " and role='VP' ";
			if(role.equals("D")) query = " and role in ('DD','SD') ";
			if(role.equals("M")) query = " and role in ('SM','DM','RM') ";
			if(role.equals("TL")) query = " and role='TL' ";
			ptst = con.prepareStatement("select username, fullname, mhusers_id from mhusers m, userpermissions u where deleteflag=0 and m.mhusers_id=u.userid "+query+" order by fullname");
			System.out.println(query);
			rs= ptst.executeQuery();
			while(rs.next()) {
				out.println("<option data-id='"+rs.getString(3)+"' value='"+rs.getString(1)+"'>"+rs.getString(2) +"</option>");
			}

		} // end if action role

		if(action != null && action.equals("callreport") ){

			List<String> list = new ArrayList<String>();

			out.println("<div class=\"row m-0\">");
			out.println("<div class=\"col-12\" id='reports'>");
            out.println("<table class='table table-sm tablesorter' id='myTable'>");
			

			
			
			Calendar cal = Calendar.getInstance();
		    cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
			DateFormat df = new SimpleDateFormat("MM/dd");
			DateFormat df1 = new SimpleDateFormat("MM-dd-yyyy");
			DateFormat df2 = new SimpleDateFormat("yyyy-MM-dd");
			DateFormat df3 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
			DateFormat year = new SimpleDateFormat("yyyy");
			DateFormat mmyear = new SimpleDateFormat("yyyy-MM");
			DateFormat df4 = new SimpleDateFormat("MM/dd/yyyy");

			

			String date1="",date2="";
			String datequery="";

			if(date!=null && date.equals("TD")) { list.add(df2.format(new Date()));//datequery =  " and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt)))= '"+ df2.format(new Date())+"'";

					date1 = df2.format(new Date());
					date2 = df2.format(new Date());
			}
			if(date!=null && date.equals("YD")) {
						Calendar cal1 = Calendar.getInstance();
						cal1.add(Calendar.DATE, -1);
					//	datequery =  " and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt)))= '"+ df2.format(cal1.getTime())+"'";
					list.add( df2.format(cal1.getTime()));
					date1 = df2.format(cal1.getTime());
					date2 = df2.format(cal1.getTime());
			}
			if(date!=null && date.equals("TW")){
					Calendar c = Calendar.getInstance();
					c.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
					date1 = df2.format(c.getTime());
					c.add(Calendar.DATE, 6);
					date2 = df2.format(c.getTime());

					//datequery = " and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) >= '"+date1+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) <= '"+date2+"'";
					list = getDates(date1,date2);
			}

			if(date!=null && date.equals("LW")){
						cal = Calendar.getInstance();
					cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
					cal.add(Calendar.DAY_OF_WEEK, -7);
					date1 = df2.format(cal.getTime());
					

					cal = Calendar.getInstance();
					cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
					date2 = df2.format(cal.getTime());

					//datequery = " and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) >= '"+date1+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) <= '"+date2+"'";

					list = getDates(date1,date2);
			}
			if(date!=null && date.equals("btwDates")) 	{	
			//				datequery =" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) >= '"+fromDate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) <= '"+toDate+"'";
			date1  = df2.format(df1.parse(fromDate)); date2 = df2.format(df1.parse(toDate));
			list = getDates(df2.format(df1.parse(fromDate)),df2.format(df1.parse(toDate)));
			}

			
				//out.println("<tr height=25px><th colspan=9>Date: "+df1.format(new Date())+"</th></tr>");
				//System.out.println("select distinct userid, username, ext from callreport_india_detailed where userid in ("+userid+") order by username");
		int rows=0;
				out.println("<thead><tr><th></th>");
				for(String dt: list) out.println("<th>"+dt+"</th>");
					out.println("</tr></thead>");


				System.out.println("userid --> "+ userid); System.out.println("date1 --> "+ date1);  System.out.println("date2 --> "+ date2); 
				cs = con.prepareCall("{CALL  dbo.usp_call_activity_report_india(?,?,?)}");
				cs.setString(1,userid);  // recrid
				cs.setString(2,date1);  // date1
				cs.setString(3, date2);  // date2
				rs = cs.executeQuery();
				while(rs.next()){
					rows =4;
					out.println("<tr ><td >"+rs.getString("username") +" x "+ rs.getString("ext") +"</td>");
					for(String dt : list) {
						
			
						out.println("<td><button onclick='openTotal(\""+rs.getString("userid") +"\" , \""+dt+"\")' class='btn btn-sm btn-link'>");
						//out.println("date -->"+ df4.format(df2.parse(dt)));
						 try{ out.println(getData(replaceNull(rs.getString(df4.format(df2.parse(dt)))))); }catch(Exception e) {System.out.println(e); }
						out.println("</button></td>");

					}// end for dt */
					//out.println("</tr>");
				}// end while

/*
				ptst = con.prepareStatement("select distinct userid, username from callreport_india_detailed where userid in ("+userid+") order by username");
				rs1 =ptst.executeQuery();
				while(rs1.next()) {
					
					ptst5 =  con.prepareStatement("select ext from callreport_india_detailed where userid="+rs1.getString(1)+" order by call_dt desc");
					rs3 = ptst5.executeQuery();
					if(rs3.next()) ext = rs3.getString(1);

					out.println("<tr ><td >"+rs1.getString("username") +" x "+ ext +"</td>");
					//System.out.println("select CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))), count(*) from callreport_india_detailed where  userid="+rs1.getString(1) +" "+ datequery +" group by CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) ");
					//ptst2 = con.prepareStatement("select CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))), count(*) from callreport_india_detailed where  userid="+rs1.getString(1) +" "+ datequery +" group by CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) ");

					

					for(String dt : list) {
						
						//out.println("select  count(userid) from callreport_india_detailed where  userid="+rs1.getString(1) +" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) ='"+dt+"'");

						ptst2 = con.prepareStatement("select  count(userid) from callreport_india_detailed where  userid="+rs1.getString(1) +" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, call_dt))) ='"+dt+"'");
						
						rs =ptst2.executeQuery();
						if(rs.next()) {					
									
									//out.println("<td>&nbsp;</td>");
									//out.println("<td>&nbsp;&nbsp;"+df1.format(df3.parse(rs.getString(1)))+"</td>");
									out.println("<td><button onclick='openTotal(\""+rs1.getString("userid") +"\" , \""+dt+"\")' class='btn btn-sm btn-link'>"+rs.getString(1)+"</button></td>");
									
						}
					}		
					
					out.println("</tr>");
				}// end for

*/
			
			

		} // end if call_report

	}catch(Exception e){System.out.println(e); }
%>

<%!

public  List<String> getDates(String startdate, String enddate)
{
    List<String> dates = new ArrayList<String>();
	try{
	SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
	
	Calendar calendar = new GregorianCalendar();
    calendar.setTime(sdf.parse(startdate));

    while (calendar.getTime().before(sdf.parse(enddate)))
    {
        Date result = calendar.getTime();
        dates.add(sdf.format(result));
        calendar.add(Calendar.DATE, 1);
    }
	}catch(Exception e){System.out.println(e); }
    return dates;
}

			public String replaceNull(String name) {
				String value="";
				if(name == null || name.equals("null")) value="";
				else value = name;

				return value;
			}
public String getData(String calls){
	String value="";
	try{
		if(!calls.equals("")){
			value  =calls.substring(0,calls.indexOf("(") ) + " ( "+ getFormat(calls.substring(calls.indexOf("(")+1,calls.indexOf(")"))) + "  ) " ;
		}
	}catch(Exception e){System.out.println(e); }

	return value;
}
public static String getFormat(String indur){
	  String source="";

	  SimpleDateFormat sdf = new SimpleDateFormat("HH : mm : ss");
	  Date d= null;
	  int hh=0, mm=0, ss=0;
try{
	   int time = Integer.parseInt(indur);

	   ss = (time%60);
	   mm = (time/60);
	   
	   if(mm >60) { hh = hh+ (mm/60); mm = (mm%60); }

}catch(Exception e){System.out.println(e); }
	source =  hh +" : "+ mm +" : "+ss;


	  return source;
 }
%>