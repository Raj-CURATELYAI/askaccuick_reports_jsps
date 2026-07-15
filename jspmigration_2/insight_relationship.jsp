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

	String jobid="", statusid="";
		
		int totjobs=0,p2r=0,rel=0,p2r1=0,rel1=0;

    try{
        con = db.getConnection();

		ptst = con.prepareStatement("select count (reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'and j.status != '0: Canceled' ");
		
		ptst1 = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'and j.status != '0: Canceled'  and j.user3_logical=1");

		ptst2 = con.prepareStatement("select count(reference) from jobs j   where j.deleteflag=0 and j.id="+company+" and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"'and j.status != '0: Canceled' and j.user1_logical=1");

		ptst3 = con.prepareStatement("select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.reference=a.jobid and j.status != '0: Canceled' and j.user3_logical=1 and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status in (13,26) "); 

		ptst4 = con.prepareStatement("select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.reference=a.jobid and j.status != '0: Canceled'  and j.user1_logical=1 and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status in (13,26) ");


	}catch(Exception e){System.out.println(e); }
%>


		<% 
		JSONArray array = new JSONArray();
		JSONObject obj = null;
		
		int subs=0,  shortlist=0, interview=0, offers=0;

		if(company != null && !company.equals("") ) { 

			rs =ptst.executeQuery();
			if(rs.next()) totjobs =rs.getInt(1);
			
			rs =ptst1.executeQuery();
			if(rs.next()) p2r =rs.getInt(1);

			rs =ptst2.executeQuery();
			if(rs.next()) rel =rs.getInt(1);

			rs =ptst3.executeQuery();
			if(rs.next()) p2r1 =rs.getInt(1);

			rs =ptst4.executeQuery();
			if(rs.next()) rel1 =rs.getInt(1);

			
			
			
		}


		obj = new JSONObject();
		obj.put("per", p2r +" / "+ totjobs +" ( "+getPercentage( (totjobs-rel), p2r )+"% ) ");
		obj.put("name", "#P2R Jobs");
		array.put(obj);

		obj = new JSONObject();
		obj.put("per", rel +" / "+ totjobs +" ( "+getPercentage( (totjobs-p2r), rel)+"% ) ");
		obj.put("name", "#Headsup Jobs");
		array.put(obj);

		obj = new JSONObject();
		obj.put("per", p2r1+" / "+ p2r +" ( "+getPercentage(p2r, p2r1)+"% ) ");
		obj.put("name", "%P2R Jobs filled");
		array.put(obj);

		obj = new JSONObject();
		obj.put("per", rel1 +" / "+ rel +" ( "+getPercentage(rel, rel1)+"% ) ");
		obj.put("name", "%Heads Up Jobs Filled");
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