<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../status.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">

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

<%
System.out.println("start performance --> "+ new Date());

	String Username = request.getParameter("Username");
	String Userid = request.getParameter("Userid");

	if(Username != null ){
		session.setAttribute("Username",Username);
		session.setAttribute("Userid",Userid);
	}


	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null,ptst8=null,ptst9=null, ptst10=null, ptst11=null, ptst12=null, ptst13=null, ptst14=null, ptst15=null, ptst16=null, ptst17=null,ptst18=null;

	CallableStatement cs = null;

    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	String catg = request.getParameter("catg");
	String billrate = request.getParameter("billrate");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="11-01-2020";
	if(date1 == null ) date1="04-30-2020";

	String mergeids="";
	int offcount=0;
	String query2="";

	String query =" j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline'  "; 

	if(catg != null && catg.equals("1")) {  query += " and jcodes_id in (59,39,494) ";  query2 += " and jcodes_id in (59,39,494) "; }
	if(billrate != null && billrate.equals("1")) { query += " and JobContTargBill >= 50 "; query2 += " and JobContTargBill >= 50 "; }
    try{
        con = db.getConnection();
		//ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.id=? and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' order by dateenter desc");

		ptst = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where "+query+"  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst9 = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and j.status = '0: Canceled' "+query2+" and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");


		ptst17 = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where j.deleteflag=0 and  j.notworking=1 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst1 = con.prepareStatement("select sum(positions) from jobs j , company c WITH (NOLOCK) where "+query+"  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst2 = con.prepareStatement("select count(reference) from jobs j , company c WITH (NOLOCK) where "+query+" and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and j.status=? ");
		
		//1sub
		ptst3 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where "+ query+"  and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)=1 ");

		// 2+ subs
		ptst4 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where   "+query+"  and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)>=2 ");

		// jobs with subs
		ptst5 = con.prepareStatement("select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where  "+ query+"  and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and jobid  in(select jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where "+query+"   and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (11,14,19,20) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

	//out.println("select ( select count(distinct a.jobid)  from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  a1.statusid=a.id and a1.status in (11) ) - (select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (14,13,20,23,27,26,19) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		// zero shortlist
		ptst15 = con.prepareStatement("select count(*) from (( select distinct a.jobid from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where  "+ query +" and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  a1.statusid=a.id and a1.status in (11) ) EXCEPT (select distinct jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where "+query+" and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (14,13,20,23,27,26,19) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')) temp");

		
		// total subs , total interviews , interview backouts, offer, offerbackout

		ptst6 = con.prepareStatement("select count(jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK) where j.reference=a.jobid and "+ query +"  and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=?");

		 ptst7 = con.prepareStatement("select count(statusid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where j.reference=a.jobid  and "+query+"   and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		 ptst18 = con.prepareStatement("select count(distinct jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)  where j.reference=a.jobid and  "+query+"   and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		// shortlist(subs with in 24 hours)
		  ptst10 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog  WITH (NOLOCK) where status=14 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where "+query+"  and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  <=  DATEADD(day, 1,j.dateenter))") ;

		// subs after 24 hours
		  ptst11 = con.prepareStatement("select count(jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j WITH (NOLOCK)   where j.reference=a.jobid and "+ query+"   and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  >  DATEADD(day, 1,j.dateenter)") ;

		  // shortlist(subs after 24 hours)
		  ptst12 = con.prepareStatement("select count(distinct statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=14 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and "+query+"  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  >  DATEADD(day, 1,j.dateenter))") ;

		  // interview(subs with in 24 hours)
		  ptst13 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=20 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and "+ query +" and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  <=  DATEADD(day, 1,j.dateenter))") ;

		  //interview(subs after 24 hours)
		  ptst14 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog WITH (NOLOCK) where status=20 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and "+ query +"  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  >  DATEADD(day, 1,j.dateenter))") ;



		 // no of subs allowed
		 ptst8 = con.prepareStatement("select sum(j.user5_numeric) from jobs j , company c WITH (NOLOCK) where "+query+"  and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");



        
	}catch(Exception e){System.out.println(e); }
%>
<script>

    function downloadEXL() {

		let excelName = '<%=compName%>_Performance';
		let sheetName = "Sheet JS";
		downloadExcel(excelName, sheetName);

    }
</script>

<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
	.bg-orange{
		background-color: orange;
	}
	.bg-yellow{
		background-color: #FFFF00;
	}
	.main{
		text-align: center;
	}
	.per{
		font-weight: bold;
	}
	.text{
		font-size: 11px;
	}
</style>
<script>
	function openReport(val){
		switch(val) {
			case 'jobsOpened':
				window.parent.openAnalysisReport('analysis_jobs_open', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs Opened', '<%=catg%>','<%=billrate%>')
				break;
			case 'noOfPositions':
				break;
			case 'jobsCancell':
				window.parent.openAnalysisReport('analysis_jobs_cancelled', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs Cancelled', '<%=catg%>','<%=billrate%>')
				break;
			case 'fillbyClient':
				window.parent.openAnalysisReport('analysis_jobs_closed', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs Fill By Client', '<%=catg%>','<%=billrate%>')
				break;
			case 'jobsnotworking':
				window.parent.openAnalysisReport('perform_jobs_notworking', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs NotWorking', '<%=catg%>','<%=billrate%>')
				break;
			case 'jobsnotsub':
				window.parent.openAnalysisReport('perform_jobs_notsub', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs with out  subs', '<%=catg%>','<%=billrate%>')
				break;
			case 'jobssub':
				window.parent.openAnalysisReport('perform_jobs_sub', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs with  subs', '<%=catg%>','<%=billrate%>')
				break;
			case 'jobssub24':
				window.parent.openAnalysisReport('perform_jobs_sub_24', '<%=company%>', '<%=date%>', '<%=date1%>', 'Jobs with  subs', '<%=catg%>','<%=billrate%>')
				break;
			case 'totsubs':
				window.parent.openAnalysisReport('analysis_submission', '<%=company%>', '<%=date%>', '<%=date1%>', 'Total subs', '<%=catg%>','<%=billrate%>')
				break;
			case 'shzero':
				window.parent.openAnalysisReport('perform_zero_shortlist', '<%=company%>', '<%=date%>', '<%=date1%>', 'Zero Shortlist', '<%=catg%>','<%=billrate%>')
				break;
			case 'sh':
				window.parent.openAnalysisReport('analysis_shortlist', '<%=company%>', '<%=date%>', '<%=date1%>', 'Shortlist', '<%=catg%>','<%=billrate%>')
				break;
			case 'subs24':
				window.parent.openAnalysisReport('perform_subs_24', '<%=company%>', '<%=date%>', '<%=date1%>', 'Subs within 24 hrs', '<%=catg%>','<%=billrate%>')
				break;
			case 'sh24':
				window.parent.openAnalysisReport('perform_sh_24', '<%=company%>', '<%=date%>', '<%=date1%>', 'Shortlist (subs within 24 hrs)', '<%=catg%>','<%=billrate%>')
				break;
			case 'subs48':
				window.parent.openAnalysisReport('perform_subs_48', '<%=company%>', '<%=date%>', '<%=date1%>', 'Subs after 24 hrs', '<%=catg%>','<%=billrate%>')
				break;
			case 'sh48':
				window.parent.openAnalysisReport('perform_sh_48', '<%=company%>', '<%=date%>', '<%=date1%>', 'Shortlist (subs after 24 hrs)', '<%=catg%>','<%=billrate%>')
				break;
			case 'int':
				window.parent.openAnalysisReport('analysis_interview', '<%=company%>', '<%=date%>', '<%=date1%>', 'Interviews', '<%=catg%>','<%=billrate%>')
				break;
			case 'int24':
				window.parent.openAnalysisReport('perform_int_24', '<%=company%>', '<%=date%>', '<%=date1%>', 'Interview (subs with in  24 hrs)', '<%=catg%>','<%=billrate%>')
				break;
			case 'int48':
				window.parent.openAnalysisReport('perform_int_48', '<%=company%>', '<%=date%>', '<%=date1%>', 'Interview (subs after 24 hrs)', '<%=catg%>','<%=billrate%>')
				break;
			case 'intbackout':
				window.parent.openAnalysisReport('perform_int_backout', '<%=company%>', '<%=date%>', '<%=date1%>', 'Interview backouts', '<%=catg%>','<%=billrate%>')
				break;
			case 'offer':
				window.parent.openAnalysisReport('analysis_offers', '<%=company%>', '<%=date%>', '<%=date1%>', 'Offers', '<%=catg%>','<%=billrate%>')
				break;
			case 'bad':
				window.parent.openAnalysisReport('analysis_offers_backout', '<%=company%>', '<%=date%>', '<%=date1%>', 'Offer Fallouts', '<%=catg%>','<%=billrate%>')
				break;
			case 'start':
				window.parent.openAnalysisReport('analysis_starts', '<%=company%>', '<%=date%>', '<%=date1%>', 'Starts', '<%=catg%>','<%=billrate%>')
				break;
			default:
				// code block
		}
	}
	$(document).ready(function(){
		let jobsWithSubsCount  = Number($('#jobsWithSubsCount').attr("data-count"));
		let shortlistCount  = Number($('#shortlistCount').attr("data-count"));
		// 90% or above Green
		// 80% to 89%  Yellow
		// 70% to 79%  Orange
		// 0% to 69%  Red
		// $('#jobsWithSubsCount, #shortlistCount').addClass('text-white');
		if(jobsWithSubsCount >= 90){
			$('#jobsWithSubsCount').addClass('text-white bg-success');
		} else if(jobsWithSubsCount >= 80){
			$('#jobsWithSubsCount').addClass('bg-yellow');
		} else if(jobsWithSubsCount >= 70){
			$('#jobsWithSubsCount').addClass('text-white bg-orange');
		} else if(jobsWithSubsCount == 0 || jobsWithSubsCount){
			$('#jobsWithSubsCount').addClass('text-white bg-danger');
		}
		if(shortlistCount >= 90){
			$('#shortlistCount').addClass('text-white bg-success');
		} else if(shortlistCount >= 80){
			$('#shortlistCount').addClass('bg-yellow');
		} else if(shortlistCount >= 70){
			$('#shortlistCount').addClass('text-white bg-orange');
		} else if(shortlistCount == 0 || shortlistCount){
			$('#shortlistCount').addClass('text-white bg-danger');
		}
	});
	

</script>
<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
	a.link {
		color: #007bff !important;
		cursor: pointer !important;
	}
	a.link:hover {
		text-decoration: underline !important;
	}
	#sagar_jobs tr:nth-of-type(odd) {
		background-color: rgba(0,0,0,.05);
	}
	#sagar_jobs > .row:nth-of-type(odd) {
		border-top: 1px solid #dee2e6;
		border-bottom: 1px solid #dee2e6;
	}
	tr td:first-child{
		font-weight: 700!important;
	}
	tr:last-child{
		border-bottom: 1px solid #dee2e6;
	}
	td{
		border: 1px solid #dee2e6;
	}
	#theadTrId th:nth-child(1){
		width: 35%;
	}
	#theadTrId th:nth-child(2){
		width: 20%;
	}
	#theadTrId th:nth-child(3){
		width: 45%;
	}
</style>
<body>
   <div class='container-fluid px-5 py-3'>
	<div class='analysis' style='width: 100%'>
		<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2' onclick='downloadEXL()'>
			Export to Excel
		</a>
	</div>
	<div class='d-flex justify-content-center my-3'>
		<% if(company != null && !company.equals("") ) { %>

		<table  cellspacing=2 cellpadding=2 class='table table-sm table-striped' style='width: 620px;' id='sagar_jobs'>
			<thead>
				<tr height=30px id='theadTrId'><th>Key Performance Indicators </th><th>Number</th><th>Percentage</th></tr>
			</thead>
			<tbody id="tbodyId">
				<%
					int count=0 , totreq=0, reqsub=0 , reqsub24=0, positions=0, allowedsubs=0,totsubs=0 , subs24=0, subs48=0, sh24=0, sh48=0, int24=0, int48=0, shcount=0, intcount=0,intbackcount=0,badcount=0,startcount=0 , canreq=0, shzero=0 , notreq=0, fillbyclient=0;

		if(catg == null || catg.equals("null") || catg.equals("")) catg ="0";
		if(billrate == null || billrate.equals("null") || billrate.equals("")) billrate ="0";

		List <String> list = new ArrayList<String>();

			cs = con.prepareCall("{CALL dbo.usp_clientperformance_id(?,?,?,?,?)}");
			cs.setString(1,company);  // daysback
			cs.setString(2,billrate);  // daysback
			cs.setString(3,catg);  // daysback
			cs.setString(4,date);  // fromdate
			cs.setString(5,date1);  // todate
			rs = cs.executeQuery();
			while(rs.next())list.add(rs.getString(1)+"~"+rs.getString(2)+"~"+rs.getString(3)+"~"+rs.getString(4)+"~"+rs.getString(5)+"~"+rs.getString(6)+"~"+rs.getString(7)+"~"+rs.getString(8)+"~"+rs.getString(9)+"~"+rs.getString(10)+"~"+rs.getString(11)+"~"+rs.getString(12)+"~"+rs.getString(13)+"~"+rs.getString(14)+"~"+rs.getString(15)+"~"+rs.getString(16)+"~"+rs.getString(17)+"~"+rs.getString(18)+"~"+rs.getString(19));
//out.println(list);
			totreq = getCol(list,0); canreq = getCol(list,1); notreq = getCol(list,2); positions = getCol(list,3); allowedsubs = getCol(list,4); reqsub = getCol(list,5); totsubs = getCol(list,6); reqsub24 = getCol(list,7); subs24 = getCol(list,8); shcount = getCol(list,9); shzero = (reqsub - getCol(list,10)); sh24 = getCol(list,11); intcount = getCol(list,12); int24 = getCol(list,13); intbackcount = getCol(list,14); offcount = getCol(list,15); badcount = getCol(list,16); startcount = getCol(list,18); fillbyclient = getCol(list,17);  subs48 = totsubs-subs24;  sh48 = shcount-sh24; int48 = intcount-int24;

						out.println("<tr height=25px><th>Jobs (Not Cancelled)</th>");
						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsOpened\")'>"+totreq+"</a></td>"); 
						out.println("<td></td>");
						out.println("</tr>");

					
						out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs Cancelled</th>");
						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsCancell\")'>"+canreq+"</a></td>"); 
						out.println("<td></td>");
						out.println("</tr>");

					
						out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs Declined</th>");				
					//	out.println("<td>"+notreq+"</td>"); 
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsnotworking\")'>"+notreq+"</a></td>"); 
						out.println("<td></td>");
						out.println("<td></td>");
						out.println("</tr>");
					

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>Positions</th>");						
						out.println("<td class='py-1 text-center'>"+positions+"</td>"); 
						out.println("<td></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>Subs allowed</th>");					

						if(company.equals("13226")) allowedsubs = totreq * 2;
						out.println("<td class='py-1 text-center'>"+allowedsubs+"</td>");
						out.println("<td></td>");
						out.println("</tr>");

						


						out.println("<tr height=25px><th>Job W/O Subs </th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsnotsub\")'>"+(totreq-reqsub)+"</a></td>"); 
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totreq, (totreq-reqsub))+"%</div><div class='text'>of jobs</div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th> Jobs with subs</th>");
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobssub\")'>"+reqsub+"</a></td>");
						out.println("<td id='jobsWithSubsCount' data-count='"+getPercentage(totreq, reqsub)+"'><div class='main'><div class='per'>"+getPercentage(totreq, reqsub)+"%</div><div class='text'>of jobs</div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs with subs in 24 hours</th>");					
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobssub24\")'>"+reqsub24+"</a></td>"); 						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totreq, reqsub24)+"%</div><div class='text'>of jobs</div></div></td>");
						out.println("</tr>");


						out.println("<tr height=25px><th>  Subs</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"totsubs\")'>"+totsubs+"</a></td>"); 
						out.println("<td><div class='main'><div class='per'>"+getRatio(positions, totsubs)+" : 1</div><div class='text'>  subs per position</div></div></td>");
						//out.println("<td><div class='main'><div class='per'>"+getPercentage(allowedsubs, totsubs)+"%</div><div class='text'>of allowed sub</div></div></td>");
						// out.println("<td>"+ getPercentage(allowedsubs,totsubs)+"%</td>");
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs with Zero Shortlists</th>");
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"shzero\")'>"+shzero+"</a></td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totreq,shzero)+"%</div><div class='text'>of jobs</div></div></td>");						
						out.println("</tr>");


						out.println("<tr height=25px><th>  Shortlists</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"sh\")'>"+shcount+"</a></td>");
						out.println("<td id='shortlistCount' data-count='"+getPercentage(totsubs,shcount)+"'><div class='main'><div class='per'>"+getPercentage(totsubs,shcount)+"%</div><div class='text'>of subs</div></div></td>");
						out.println("</tr>");

						

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Subs < 24Hrs</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"subs24\")'>"+subs24+"</a></td>"); 						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totsubs,subs24)+"%</div><div class='text'>of subs</div></div></td>");						
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'> Shortlist (Subs < 24Hrs)</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"sh24\")'>"+sh24+"</a></td>");						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(subs24,sh24)+"%</div><div class='text'>of subs (< 24)</div></div></td>");						
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Subs > 24Hrs </th>");
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"subs48\")'>"+subs48+"</a></td>"); 						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totsubs,subs48)+"%</div><div class='text'>of subs</div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'> Shortlist (Subs > 24Hrs)</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"sh48\")'>"+sh48+"</a></td>"); 						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(subs48,sh48)+"%</div><div class='text'>of subs (>24)</div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th>  Interviews</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"int\")'>"+intcount+"</a></td>"); 						
						out.println("<td><div class='main d-flex justify-content-center'><div><div class='per'>&nbsp;</div><div class='text pr-3'>of</div></div><div><div class='per'>"+getPercentage(totsubs,intcount)+"% </div><div class='text'>subs </div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(shcount,intcount)+"%</div><div class='text'>shortlist</div></div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'> Interviews (Subs < 24Hrs) </th>");
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"int24\")'>"+int24+"</a></td>"); 
						out.println("<td><div class='main d-flex justify-content-center'><div><div class='per'>&nbsp;</div><div class='text pr-3'>of</div></div><div><div class='per'>"+getPercentage(intcount,int24)+"% </div><div class='text'>interview </div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(subs24,int24)+"%</div><div class='text'>Subs ( < 24)</div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(sh24,int24)+"%</div><div class='text'>Shortlists ( < 24)</div></div></div></td>");
						
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'> Interviews (Subs > 24Hrs)</th>");
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"int48\")'>"+int48+"</a></td>"); 
						out.println("<td><div class='main d-flex justify-content-center'><div><div class='per'>&nbsp;</div><div class='text pr-3'>of</div></div><div><div class='per'>"+getPercentage(intcount,int48)+"% </div><div class='text'>interview </div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(subs48,int48)+"%</div><div class='text'>Subs ( > 24)</div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(sh48,int48)+"%</div><div class='text'>Shortlists ( > 24)</div></div></div></td>");
						
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Interview backouts</th>");						 
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"intbackout\")'>"+intbackcount+"</a></td>"); 						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,intbackcount)+"%</div><div class='text'>of interviews</div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th>  Offers</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"offer\")'>"+offcount+"</a></td>");						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,offcount)+"%</div><div class='text'>of interviews</div></div></td>");
						out.println("</tr>");

						out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Offer Fallouts</th>");						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"bad\")'>"+badcount+"</a></td>"); 						
						out.println("<td><div class='main'><div class='per'>"+getPercentage(offcount,badcount)+"%</div><div class='text'>of offers</div></div></td>");
						out.println("</tr>");

				

					out.println("<tr height=25px><th> Fills</th>");
						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"start\")'>"+startcount+"</a></td>"); 
						out.println("<td><div class='main'><div class='per'>"+getPercentage1(positions,startcount)+"%</div><div class='text'>of Positions</div></div></td>");
					out.println("</tr>");
					

					out.println("<tr height=25px><th> Job filled by client </th>");
						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"fillbyClient\")'>"+fillbyclient+"</a></td><td></td>"); 
						//out.println("<td><div class='main'><div class='per'>"+getPercentage1(positions,startcount)+"%</div><div class='text'>of Positions</div></div></td>");
					out.println("</tr>");

				/*	out.println("<tr height=25px><th>Jobs (Not Cancelled)</th>");
						rs =ptst.executeQuery();
						if(rs.next()) totreq = rs.getInt(1);
						//out.println("<td>"+totreq+"</td>"); 
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsOpened\")'>"+totreq+"</a></td>"); 
						out.println("<td></td>");
					out.println("</tr>");

					
					out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs Cancelled</th>");
						rs =ptst9.executeQuery();
						if(rs.next()) canreq = rs.getInt(1);
						//out.println("<td>"+canreq+"</td>"); 
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsCancell\")'>"+canreq+"</a></td>"); 
						out.println("<td></td>");
					out.println("</tr>");

					
					out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs Declined</th>");
						rs =ptst17.executeQuery();
						if(rs.next()) notreq = rs.getInt(1);
					//	out.println("<td>"+notreq+"</td>"); 
					out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsnotworking\")'>"+notreq+"</a></td>"); 
						out.println("<td></td>");
						out.println("<td></td>");
					out.println("</tr>");
					

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>Positions</th>");
						rs1 =ptst1.executeQuery();
						if(rs1.next()) out.println("<td class='py-1 text-center'>"+rs1.getString(1)+"</td>"); else out.println("<td></td>");
						out.println("<td></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>Subs allowed</th>");
						rs =ptst8.executeQuery();
						if(rs.next()) allowedsubs = rs.getInt(1); 

						if(company.equals("13226")) allowedsubs = totreq * 2;
						out.println("<td class='py-1 text-center'>"+allowedsubs+"</td>");
						out.println("<td></td>");
					out.println("</tr>");

						rs =ptst5.executeQuery();
						if(rs.next()) reqsub = rs.getInt(1); 


					out.println("<tr height=25px><th>Job W/O Subs </th>");
						
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobsnotsub\")'>"+(totreq-reqsub)+"</a></td>"); 
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totreq, (totreq-reqsub))+"%</div><div class='text'>of jobs</div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th> Jobs with subs</th>");
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobssub\")'>"+reqsub+"</a></td>");
						out.println("<td id='jobsWithSubsCount' data-count='"+getPercentage(totreq, reqsub)+"'><div class='main'><div class='per'>"+getPercentage(totreq, reqsub)+"%</div><div class='text'>of jobs</div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs with subs in 24 hours</th>");
						rs =ptst18.executeQuery();
						if(rs.next()) reqsub24 = rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"jobssub24\")'>"+reqsub24+"</a></td>"); 
						// out.println("<td>"+getPercentage(totreq, reqsub24)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totreq, reqsub24)+"%</div><div class='text'>of jobs</div></div></td>");
					out.println("</tr>");


					out.println("<tr height=25px><th>  Subs</th>");
						ptst6.setString(1,"11");
						rs =ptst6.executeQuery();
						if(rs.next()) totsubs = rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"totsubs\")'>"+totsubs+"</a></td>"); 
						out.println("<td><div class='main'><div class='per'>"+getPercentage(allowedsubs, totsubs)+"%</div><div class='text'>of allowed sub</div></div></td>");
						// out.println("<td>"+ getPercentage(allowedsubs,totsubs)+"%</td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>Jobs with Zero Shortlists</th>");
						
						rs =ptst15.executeQuery();
						if(rs.next()) shzero= rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"shzero\")'>"+shzero+"</a></td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totreq,shzero)+"%</div><div class='text'>of jobs</div></div></td>");
						// out.println("<td>"+getPercentage(totreq,shzero)+"%</td>");
					out.println("</tr>");


					out.println("<tr height=25px><th>  Shortlists</th>");
						ptst6.setString(1,"14");
						rs =ptst6.executeQuery();
						if(rs.next()) shcount= rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"sh\")'>"+shcount+"</a></td>");
						out.println("<td id='shortlistCount' data-count='"+getPercentage(totsubs,shcount)+"'><div class='main'><div class='per'>"+getPercentage(totsubs,shcount)+"%</div><div class='text'>of subs</div></div></td>");
					out.println("</tr>");

						//ptst2 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+crdate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+crdate1+"' and status=11 and statusid in (select id from test.dbo.accopenresumes where jobid in ("+mergeids+") ) ");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Subs < 24Hrs</th>");
					
						rs =ptst7.executeQuery();
						if(rs.next()) subs24 =rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"subs24\")'>"+subs24+"</a></td>"); 
						//out.println("<td>"+subs24+"</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totsubs,subs24)+"%</div><div class='text'>of subs</div></div></td>");
						// out.println("<td>"+getPercentage(totsubs,subs24)+"%</td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'> Shortlist (Subs < 24Hrs)</th>");
					
						rs =ptst10.executeQuery();
						if(rs.next()) sh24 =rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"sh24\")'>"+sh24+"</a></td>"); 
						//out.println("<td>"+sh24+"</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(subs24,sh24)+"%</div><div class='text'>of subs (< 24)</div></div></td>");
						// out.println("<td>"+getPercentage(subs24,sh24)+"%</td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Subs > 24Hrs </th>");
					
						rs =ptst11.executeQuery();
						if(rs.next()) subs48 =rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"subs48\")'>"+subs48+"</a></td>"); 
						// out.println("<td>"+subs48+"</td>");
						// out.println("<td>"+getPercentage(totsubs,subs48)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(totsubs,subs48)+"%</div><div class='text'>of subs</div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'> Shortlist (Subs > 24Hrs)</th>");
					
						rs =ptst12.executeQuery();
						if(rs.next()) sh48 =rs.getInt(1);

						//sh48 = shcount-sh24;
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"sh48\")'>"+sh48+"</a></td>"); 
						//out.println("<td>"+sh48+"</td>");
						// out.println("<td>"+getPercentage(subs48,sh48)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(subs48,sh48)+"%</div><div class='text'>of subs (>24)</div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th>  Interviews</th>");
						ptst6.setString(1,"20");
						rs =ptst6.executeQuery();
						if(rs.next())intcount= rs.getInt(1);
						//out.println("<td>"+intcount+"</td>"); 
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"int\")'>"+intcount+"</a></td>"); 
						// out.println("<td>"+getPercentage(totsubs,intcount)+"% / "+getPercentage(shcount,intcount)+"% </td>");
						out.println("<td><div class='main d-flex justify-content-center'><div><div class='per'>&nbsp;</div><div class='text pr-3'>of</div></div><div><div class='per'>"+getPercentage(totsubs,intcount)+"% </div><div class='text'>subs </div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(shcount,intcount)+"%</div><div class='text'>shortlist</div></div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'> Interviews (Subs < 24Hrs) </th>");
					
						rs =ptst13.executeQuery();
						if(rs.next()) int24 =rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"int24\")'>"+int24+"</a></td>"); 
						//out.println("<td>"+ int24 +"</td>");
						// out.println("<td>"+getPercentage(intcount,int24)+"% / "+ getPercentage(subs24,int24)+"% / "+getPercentage(sh24,int24)+"% </td>");
						out.println("<td><div class='main d-flex justify-content-center'><div><div class='per'>&nbsp;</div><div class='text pr-3'>of</div></div><div><div class='per'>"+getPercentage(intcount,int24)+"% </div><div class='text'>interview </div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(subs24,int24)+"%</div><div class='text'>Subs ( < 24)</div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(sh24,int24)+"%</div><div class='text'>Shortlists ( < 24)</div></div></div></td>");
						// out.println("<td>of interview / Subs ( < 24Hr) / Shortlists ( < 24Hr) </td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'> Interviews (Subs > 24Hrs)</th>");
					
						rs =ptst14.executeQuery();
						if(rs.next()) int48 =rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"int48\")'>"+int48+"</a></td>"); 
						//out.println("<td>"+int48+"</td>");
						// out.println("<td>"+getPercentage(intcount,int48)+"% / "+ getPercentage(subs48,int48)+"% / "+getPercentage(sh48,int48)+"%  </td>");
						out.println("<td><div class='main d-flex justify-content-center'><div><div class='per'>&nbsp;</div><div class='text pr-3'>of</div></div><div><div class='per'>"+getPercentage(intcount,int48)+"% </div><div class='text'>interview </div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(subs48,int48)+"%</div><div class='text'>Subs ( > 24)</div></div><div><div class='per px-1'>/</div><div class='text'>&nbsp;</div></div><div><div class='per'>"+getPercentage(sh48,int48)+"%</div><div class='text'>Shortlists ( > 24)</div></div></div></td>");
						// out.println("<td>of interview / Subs ( > 24Hr) / Shortlists ( > 24Hr) </td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Interview backouts</th>");
						ptst6.setString(1,"22");
						rs =ptst6.executeQuery();
						if(rs.next()) intbackcount = rs.getInt(1); 
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"intbackout\")'>"+intbackcount+"</a></td>"); 
						//out.println("<td>"+intbackcount+"</td>"); 
						// out.println("<td>"+getPercentage(intcount,intbackcount)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,intbackcount)+"%</div><div class='text'>of interviews</div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th>  Offers</th>");
						ptst6.setString(1,"13");
						rs =ptst6.executeQuery();
						if(rs.next()) offcount = rs.getInt(1);

						ptst6.setString(1,"26");
						rs =ptst6.executeQuery();
						if(rs.next()) offcount += rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"offer\")'>"+offcount+"</a></td>"); 	
						//out.println("<td>"+offcount+"</td>"); 
						// out.println("<td>"+getPercentage(intcount,offcount)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(intcount,offcount)+"%</div><div class='text'>of interviews</div></div></td>");
					out.println("</tr>");

					out.println("<tr height=25px><th class='font-weight-normal text-muted'>  Offer Fallouts</th>");
						ptst6.setString(1,"16");
						rs =ptst6.executeQuery();
						if(rs.next()) badcount = rs.getInt(1);

						ptst6.setString(1,"29");
						rs =ptst6.executeQuery();
						if(rs.next()) badcount += rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"bad\")'>"+badcount+"</a></td>"); 
						//out.println("<td>"+badcount+"</td>"); 
						// out.println("<td>"+getPercentage(offcount,badcount)+"%</td>");
						out.println("<td><div class='main'><div class='per'>"+getPercentage(offcount,badcount)+"%</div><div class='text'>of offers</div></div></td>");
					out.println("</tr>");

					// out.println("<tr height=25px><th>  Starts</th>");
						// ptst6.setString(1,"23");
						// rs =ptst6.executeQuery();
						// if(rs.next()) startcount = rs.getInt(1);
						// out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"start\")'>"+startcount+"</a></td>"); 
						// out.println("<td><div class='main'><div class='per'>"+getPercentage(offcount,startcount)+"%</div><div class='text'>of offers</div></div></td>");
					// out.println("</tr>");

					out.println("<tr height=25px><th> Fills</th>");
						ptst6.setString(1,"23");
						rs =ptst6.executeQuery();
						if(rs.next()) startcount = rs.getInt(1);
						out.println("<td class='py-1 text-center'><a class='link' onclick='openReport(\"start\")'>"+startcount+"</a></td>"); 
						out.println("<td><div class='main'><div class='per'>"+getPercentage1(rs1.getInt(1),startcount)+"%</div><div class='text'>of Positions</div></div></td>");
					out.println("</tr>");
*/
				%>

			</tbody>
		</table>
		
		<% } 
		
		System.out.println("end performance --> "+ new Date());

		%>
	</div>
    
	

    </div>
</body>
</html>

<%!

public int getCol(List <String> list ,  int col)
{
	int value=0;
		for(String l : list){
			
				try{
					if(col != 15 && col != 16 )
						if(l.split("~")[col] != null && !l.split("~")[col].equals("null") ) {  value = Integer.parseInt(l.split("~")[col]); break; }
					if(l.split("~")[col] != null && !l.split("~")[col].equals("null") ) {  value += Integer.parseInt(l.split("~")[col]);  }
				}catch(Exception e){System.out.println(e); }
			
		}// end for
		
	return value;
}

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

public String getRatio(int tot, int val){
			DecimalFormat df=new DecimalFormat("#.#");
		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ (val * 100 )/tot );
	if(tot !=0 ) return  df.format((double)(val )/tot);
	return "";
}

public String getPercentage1(int tot, int val){

		//System.out.println("tot --> "+ tot +" value --> "+ val + " percentage --> "+ String.format("%.01f",((float)val * 100 )/tot) );
	if(tot !=0 ) return String.format("%.01f",((float)val * 100 )/tot);
	return "";
}
%>