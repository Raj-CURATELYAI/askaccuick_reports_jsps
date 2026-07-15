<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../status.jsp" %>
<%@include file="../clientids.jsp" %>

<%

	//String Username = (String)session.getAttribute("Username");
	//String Userid = (String)session.getAttribute("Userid");
	//if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");
	
	String Username = request.getParameter("Username");
	String Userid = request.getParameter("Userid");



	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null,ptst8=null,ptst9=null, ptst10=null, ptst11=null, ptst12=null, ptst13=null, ptst14=null, ptst15=null, ptst16=null, ptst17=null,ptst18=null, ptst_1=null;

    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2022";
	if(date1 == null ) date1="04-30-2022";
	String clientids= getClientids("Dkris") +","+getClientids("Jvish");
	if(clientids.startsWith(",")) clientids = clientids.substring(1);
	String mergeids="";
	int offcount=0;

    try{
        con = db.getConnection();
		//ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.id=? and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' order by dateenter desc");

		ptst = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled'  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst_1 = con.prepareStatement("select id, compname from company where id in ("+clientids+") order by compname ");

		ptst9 = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and j.status = '0: Canceled' and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");


		ptst17 = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and  j.notworking=1 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst1 = con.prepareStatement("select sum(positions) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled'  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst2 = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled' and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and j.status=? ");
		
		//1sub
		ptst3 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled'  and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)=1 ");

		// 2+ subs
		ptst4 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where   j.deleteflag=0  and j.status != '0: Canceled'  and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)>=2 ");

		// jobs with subs
		ptst5 = con.prepareStatement("select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where  j.deleteflag=0 and j.status != '0: Canceled'  and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and jobid  in(select jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled'   and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status=11 and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		//out.println("select ( select count(distinct a.jobid)  from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  a1.statusid=a.id and a1.status in (11) ) - (select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (14,13,20,23,27,26,19) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		// zero shortlist
		ptst15 = con.prepareStatement("select count(*) from (( select distinct a.jobid from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where  j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  a1.statusid=a.id and a1.status in (11) ) EXCEPT (select distinct jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (14,13,20,23,27,26,19) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')) temp");

		
		// total subs , total interviews , interview backouts, offer, offerbackout

		ptst6 = con.prepareStatement("select count(jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where j.reference=a.jobid and j.deleteflag=0  and j.status != '0: Canceled'  and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=?");

		 ptst7 = con.prepareStatement("select count(statusid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  WITH (NOLOCK) where j.reference=a.jobid  and j.deleteflag=0  and j.status != '0: Canceled'   and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		 ptst18 = con.prepareStatement("select count(distinct jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where j.reference=a.jobid and  j.deleteflag=0  and j.status != '0: Canceled'   and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		// shortlist(subs with in 24 hours)
		  ptst10 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=14 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  WITH (NOLOCK) where j.deleteflag=0  and j.reference=a.jobid and j.status != '0: Canceled'  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  <=  DATEADD(day, 1,j.dateenter))") ;

		// subs after 24 hours
		  ptst11 = con.prepareStatement("select count(jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where j.reference=a.jobid and j.deleteflag=0  and j.status != '0: Canceled'   and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  >  DATEADD(day, 1,j.dateenter)") ;

		  // shortlist(subs after 24 hours)
		  ptst12 = con.prepareStatement("select count(distinct statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=14 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where j.reference=a.jobid and j.deleteflag=0  and j.status != '0: Canceled'  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  >  DATEADD(day, 1,j.dateenter))") ;

		  // interview(subs with in 24 hours)
		  ptst13 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=20 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.deleteflag=0  and j.status != '0: Canceled'  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  <=  DATEADD(day, 1,j.dateenter))") ;

		  //interview(subs after 24 hours)
		  ptst14 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=20 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.deleteflag=0  and j.status != '0: Canceled'  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  >  DATEADD(day, 1,j.dateenter))") ;



		 // no of subs allowed
		 ptst8 = con.prepareStatement("select sum(j.user5_numeric) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and j.status != '0: Canceled'  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");



        
	}catch(Exception e){System.out.println(e); }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">
<title> Tejal Performance Report Summary</title>
<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>
	<script src="../bs4/custom/js/downloadExcel.js?v=345"></script>
	
	<script src="../bs4/plugin/tokenize2.min.js"></script>
	<link rel="stylesheet" href="../bs4/plugin/tokenize2.css">
	
<script language='JavaScript'>
	var Username = "<%=Username%>",
		Userid = "<%=Userid%>";
    var excelName = '<%=compName%>_Performance';
    
</script>

<script></script>
<link href="assets/css/sagar_jobs_report_performance_summary.min.css?v=2asd1" rel="stylesheet">
<script src="assets/js/tejal_report_performance_summary.js?v=2asdadadel"></script>
<style>
	#tableDiv th:first-child {
		min-width: 155px !important;
	}
	#tableDiv {
		width: calc(100vw - 200px) !important;
		margin-left: 140px !important;
	}
</style>

<body>
    <div class='container-fluid pl-5 pr-0 pt-3'>
	
    <form id='myForm' name='myForm'>
	
	<input type=hidden name='action' id='action' value='Search' >
    <div class='d-flex justify-content-end'>
    </div>
	
    <div class="row mx-auto mt-2 mb-3 mr-5 text-center" style="min-width: 600px;">
        <div class="col-12 text-right my-auto pr-0 form-inline d-flex justify-content-start">
			<div class='d-flex justify-content-start' id="accountManagerDiv">
				<label for="accountManager" class="mr-1">Account Manager:</label>
				<select type="text" id="accountManager" name="accountManager" class="mr-1" required multiple size="1" style="overflow: hidden;display: none;">
				</select>
			</div>
			<div class='d-flex justify-content-start' id="companyDiv">
				<label for="date" class="ml-2 mr-1">Select Company :</label>
				<select type="text" id="company" name="company" class="mr-1" required multiple size="1" style="overflow: hidden;display: none;">
					<%
					rs = ptst_1.executeQuery();
					while(rs.next()) out.println("<option value="+rs.getString(1)+">"+rs.getString(2) +"</option>");
					%>
				
					<!--<option value="9399">Accenture</option>
					<option value="3146">Adobe</option>
					<option value="11037">Alcon</option>
					<option value="12338">Alight</option>
					<option value="10852">Alnylam</option>
						<option value="10068">AgFirst</option>
						<option value="12493">Atrium</option>
						<option value="12363">Audible</option>
					<option value="12812">American Water</option>
					<option value="11680">AON</option>
					<option value="10276">Apple</option>
					<option value="9626">ATT</option>
					<option value="10547">BCBS-SC</option>
						<option value="12342">BirlaSoft</option>
						<option value="13100">BMS</option>
					<option value="12508">CCBSS</option>
						<option value="12509">Celgene</option>
						<option value="9957">Citizens</option>
						<option value="686">Cognizant</option>
						<option value="12366">Coke</option>
					
					<option value="12235">Cox Automotive Group</option>
						<option value="790">Cox Communications, Inc</option>
						<option value="12244">CSS</option>
						<option value="10061">Cummins</option>
						<option value="3404">CVS</option>
					<option value="12150">Dolby</option>
					<option value="12934">Einstein Health</option>
					<option value="12496">Eisenhower</option>
					<option value="12997">EPRI</option>
						<option value="1069">FannieMae</option>
						<option value="610">Fiserv</option>
					<option value="9453">GCPS Transportation</option>
					<option value="10812">Genpact</option>
					<option value="12956">Genentech</option>
					<option value="10594">Granite</option>
					<option value="12361">Great West Financials</option> 
					<option value="10583">Harvard University</option>
					<option value="12345">HCL Technologies</option>
						<option value="9597">Home Depot</option>
					<option value="12341">Infosys</option>
						<option value="12955">Logitech</option>
						<option value="12488">Keysight</option>
						<option value="12984">KPIT Technologies Inc</option>
					<option value="12152">Manpower</option>
					<option value="1732">Manhattan Associates</option>
					<option value="13116">Maximus</option>
					<option value="12368">NBC Universal</option>
					<option value="1906">NCR</option>

					<option value="10765">Sanofi</option>
					<option value="12000">SCE</option>
					<option value="12380">Sedgwick</option>
					<option value="12343">ServiceMaster</option>
					<option value="12348">ServiceNow</option>
					<option value="12520">Sharp Healthcare</option>

					<option value="12349">Stanford</option>
					<option value="10459">State Street</option>
					<option value="11866">Sony Playstation</option>
					<option value="12613">Splunk</option>
					<option value="12470">Square</option>
					<option value="13110">Stewart Title</option>
					<option value="2612">Synovus Financial Corp</option>
					<option value="12351">TechMahindra</option>
					<option value="12340">Tesla</option>
					<option value="9881">Texas Childrens Hospital</option>
					<option value="12502">Tmobile</option> 
					<option value="2584">Truist</option>
					<option value="11358">Twitter</option> 
					<option value="12242">UCSF</option>
					<option value="11936">Vanguard</option>
					<option value="12335">Westrock</option>
					<option value="11356">Workday</option>
					<option value="11617">Willis Towers Watson</option>	-->
				</select>
			</div>
			<label for="date" class="ml-3 mb-0">From :</label>
			<div class="" style='width: 20%;max-width: 200px;display: inline-flex;'>
				<input type="text" id="date" name="date" class="form-control form-control-sm" required style='width: 75%'>
			</div>
        	<label for="date1" class="mb-0">To :</label>
			<div class="" style='width: 20%;max-width: 200px;display: inline-flex;'>
				<input type="text" id="date1" name="date1" class="form-control form-control-sm" required style='width: 75%'>
			</div>
            <button type="button" class="btn btn-info btn-sm float-right ml-3" id="submitButton" onclick='getData()'>Get Data</button>
		</div>
    </div>
	<div class='my-3 outer'>

		<div id="tableDiv">
		</div>

	</div>
    
	

    </div>
</body>
</html>

<%!
public String getRecruiter(Connection con ,String recr){
	String value="";
		try{
			recr =recr.replaceAll(",","','");
			PreparedStatement ptst = con.prepareStatement("select fullname from mhusers where username in ('"+recr+"')");
			ResultSet rs =null;

			rs =ptst.executeQuery();
			while(rs.next()) value +=", "+ rs.getString(1);
		}catch(Exception e){System.out.println(e); }
		if(value.startsWith(",")) value = value.substring(1);
	return value;
}
public String getRecruiter1(Connection con ,String recr){
	String value="";
		try{
			recr =recr.replaceAll(",","','");
			PreparedStatement ptst = con.prepareStatement("select fullname from mhusers where mhusers_id ="+recr);
			ResultSet rs =null;

			rs =ptst.executeQuery();
			while(rs.next()) value = rs.getString(1);
		}catch(Exception e){System.out.println(e); }
		//if(value.startsWith(",")) value = value.substring(1);
	return value;
}
		public String getNextDate(String crdate ,int days){

			String date="";
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
				try{
					Calendar c = Calendar.getInstance();
					c.setTime(sdf.parse(crdate));
					c.add(Calendar.DATE, +days);
					date = sdf.format(c.getTime());


				}catch(Exception e){System.out.println(e); }
			return date;
		}

		public String getName(String name){

	String value="";
			value = name.toLowerCase();
		String val[] = value.split(" ");
		value="";
		for(String v: val) value += getName1(v)+" ";
		
	return value.trim();
}
public String getName1(String name){
	String value="";
	name = name.toLowerCase().trim();
		if(name.length()>0) value = String.valueOf(name.charAt(0)).toUpperCase()+name.substring(1);
	return value;
}

public int getPercentage(int tot, int val){

		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	if(tot !=0 ) return ((val * 100 )/tot);
	return 0;
}
%>