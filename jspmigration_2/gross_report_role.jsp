<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@ include file="vmsfee.jsp" %> 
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

		ptst3 =con.prepareStatement("select portfolio_manager, portfolio_payout, placement_type, gross , billrate,payrate from active_contractor_revgm where positionid=? and name=? and clientid=?  order by we_date desc");
		if(action != null && action.equals("recruiter") ){

			if(role.equals("VP")) query = " and  vp='"+role_user+"' ";
			if(role.equals("D") || role.equals("DD") || role.equals("SD")) query = " and director='"+role_user+"' ";
			if(role.equals("M") || role.equals("RM") || role.equals("SM") || role.equals("DM")) query = " and  manager='"+role_user+"'  ";
			if(role.equals("TL")) query = " and branch='"+role_user+" ";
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
			DateFormat month = new SimpleDateFormat("MM");
			DateFormat mmyear = new SimpleDateFormat("MM-yyyy");

			DateFormat monyear = new SimpleDateFormat("MMM yyyy");

			

			String date1="",date2="";
			String datequery="",datequery1="";
			List<String> list = new ArrayList<String>();
			Double gm=0.0;

			if(date!=null && date.equals("Q1")) { date1="01-2023"; date2="03-2023"; }
			if(date!=null && date.equals("Q2")) { date1="04-2023"; date2="06-2023"; }
			if(date!=null && date.equals("Q3")) { date1="07-2023"; date2="09-2023"; }
			if(date!=null && date.equals("Q4")) { date1="10-2023"; date2="12-2023"; }
			if(date!=null && date.equals("btwDates")) 	{ date1= mmyear.format(df1.parse(fromDate)); date2 = mmyear.format(df1.parse(toDate)); }
			
					list = getMonths(date1,date2);	

				
				//out.println("<tr height=25px><th colspan=9>Date: "+df1.format(new Date())+"</th></tr>");
				//System.out.println("select distinct userid, username, ext from callreport_india_detailed where userid in ("+userid+") order by username");

				//ptst3 = con.prepareStatement("select * from active_contractor_latest_1 where recr=? "+datequery1);

				out.println("<div class='col-12 font-weight-bold' >Date :<span id='dates'> "+date1 + " to "+ date2+" </span></div>");
            	out.println("<table class='table table-sm tablesorter' id='myTable'>");

				out.println("<thead><tr><th>Name</th>");
				for(String mon : list ) out.println("<th>"+ monyear.format(mmyear.parse(mon)) +"</th>");
				out.println("</tr></thead>");

				ptst = con.prepareStatement("select mhusers_id, fullname from mhusers where mhusers_id in ("+userid+") order by fullname");
				rs1 =ptst.executeQuery();
				while(rs1.next()) {
						
						out.println("<tr>");				
						out.println("<td>&nbsp;&nbsp;"+rs1.getString("fullname")+"</td>");
						
						for(String mon : list ) {
							gm=0.0;
						//	datequery = " and Month(hiredate)="+month.format(mmyear.parse(mon))+" and YEAR(hiredate)="+year.format(mmyear.parse(mon));
							datequery = " and Month(we_date)="+month.format(mmyear.parse(mon))+" and YEAR(we_date)="+year.format(mmyear.parse(mon));
							System.out.println("month --> "+ mon);

							System.out.println("select *  from active_contractor_latest_1 where ( recr=? or accmngr=? )"+ datequery);

							/*ptst2 = con.prepareStatement("select *  from active_contractor_latest_1 where ( accmanager=? or  recr=? ) "+ datequery);
							
				
						

							ptst2.setString(1,rs1.getString(2));
							ptst2.setString(2,rs1.getString(2));
							rs =ptst2.executeQuery();
							while(rs.next()){			
								//gm += getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
								 gm += getGM(ptst3,rs.getString(2),rs.getString(4),rs.getString(6));
		
	

										
							} // end while
							*/

							ptst2 = con.prepareStatement("select gross  from active_contractor_revgm where ( accmngr=? or  recr=? ) "+ datequery);
							
				
						

							ptst2.setString(1,rs1.getString(2));
							ptst2.setString(2,rs1.getString(2));
							rs =ptst2.executeQuery();
							while(rs.next()){	
								System.out.println("recruiter --> "+rs1.getString(2) +"  double -->"+rs.getString(1));		
								//gm += getGM(rs.getString(21),rs.getString(22),rs.getString(6),rs.getString(10));
								 gm += rs.getDouble(1);
		
	

										
							} // end while

							if(gm == 0.0)out.println("<td>&nbsp;</td>");
							else
							out.println("<td><button onclick=\"openTotal('"+rs1.getString("fullname")+"', `"+datequery+"`)\" class='btn btn-sm btn-link'>"+getFormat(gm)+"</button></td>");
							System.out.println("gross --> "+ gm);	
						} // end for

						

						out.println("</tr>");
				  
				}	// end rs1


            	out.println("</table>");		

			
			

		} // end if call_report

	}catch(Exception e){System.out.println(e); }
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
/*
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
		System.out.println("vms --> " +vms);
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
	System.out.println("val --> "+ val);
	int start=0,end=0;
			start = val.indexOf(".");
			if(start != -1){
				try{
					val = val.substring(0,start+5);
				}catch(Exception e){System.out.println(e); }
			}
			System.out.println("val123 --> "+ val);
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

	*/
	public List <String> getMonths(String date1, String date2){
		List <String> months = new ArrayList<String>();

		DateFormat formater = new SimpleDateFormat("MM-yyyy");

        Calendar beginCalendar = Calendar.getInstance();
        Calendar finishCalendar = Calendar.getInstance();

        try {
            beginCalendar.setTime(formater.parse(date1));
            finishCalendar.setTime(formater.parse(date2));
        } catch (ParseException e) {
            e.printStackTrace();
        }
		

		while (beginCalendar.before(finishCalendar)) {
            // add one month to date per loop
           months.add(formater.format(beginCalendar.getTime()));
            
            beginCalendar.add(Calendar.MONTH, 1);
        }
		months.add(formater.format(finishCalendar.getTime()));
		return months;
	}

%>