<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../status.jsp" %>
<%@include file="../clientids.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<meta http-equiv="X-UA-Compatible" content="ie=edge">
	<title>Performance Jobs Report</title>
	<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
	<script src="../bs4/jquery.min.js"></script>
	<script src="../bs4/js/bootstrap.bundle.min.js"></script>

	<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
	<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>
	<script src="../bs4/custom/js/goToHome.js?v=344"></script>
	<script src="../bs4/custom/js/downloadExcel.js?v=345"></script>

<%

String Username = request.getParameter("Username");
	String Userid = request.getParameter("Userid");

	if(Username != null ){
		session.setAttribute("Username",Username);
		session.setAttribute("Userid",Userid);
	}


//String Username = (String)session.getAttribute("Username");
//if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
	SimpleDateFormat year= new SimpleDateFormat("yyyy");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null;
    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String type = request.getParameter("type");
	String date = request.getParameter("date");
	String date1 = request.getParameter("date1");


	if(type == null ) type="6";
	if(date == null ) date="01-01-"+year.format(new Date());
	if(date1 == null ) date1=sdf1.format(new Date());
	
	String clientids= getClientids("Dkris") +","+getClientids("Jvish");
	if(clientids.startsWith(",")) clientids = clientids.substring(1);
//System.out.println("clientids123 ---> "+ clientids);
	String mergeids="";

	String query = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline' ";

    try{
        con = db.getConnection();
		ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.id=? and j.id=c.id and "+query+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' order by dateenter desc");

		ptst1 = con.prepareStatement("select id, compname from company where id in ("+clientids+") order by compname ");


		//ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.deleteflag=0 and j.id=? and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"'   order by dateenter desc");
		



		/*
        ptst = con.prepareStatement("select count(*) from jobs where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"' and user1_logical=1 and jobaccountManager=? ");

		ptst2 = con.prepareStatement("select count(*) from jobs where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"' and user3_logical=1 and jobaccountManager=? ");

		ptst3 = con.prepareStatement("select count(*) from jobs where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) <= '"+date1+"' and jobaccountManager=? ");

		ptst1 = con.prepareStatement("select mhusers_id, fullname, username from mhusers m , userpermissions u  where m.mhusers_id=u.userid and  deleteflag=0 and role in ('AM','D')   order by fullname");
		rs = ptst1.executeQuery();
		while(rs.next()) users.add(rs.getString(1)+","+rs.getString(2).replaceAll(","," ")+","+rs.getString(3));

		*/

        
	}catch(Exception e){System.out.println(e); }
%>

<script language='JavaScript'>
    
    $(document).ready(function(){

		<%
			if(type.equals("5")) {
				out.println("$('.analysis').show();");
				out.println("$('.notAnalysis,.performance,.analysisPerf').hide();");
			}else  if(type.equals("6")) {
				out.println("$('.analysis,.notAnalysis').hide();");
				out.println("$('.performance,.analysisPerf').show();");
			} else
				 {
				out.println("$('.analysis, .analysisPerf').hide();");
				out.println("$('.notAnalysis').show();");
			}
		%>
        $('#company').val('<%=company%>');
		 $('#type').val('<%=type%>');

        $('#myForm').on('submit', function(e){
            e.preventDefault();
           
            this.submit();
        });
		$('#type').on('change', function() {
			if(this.value == 5){
				$('.performance,.notAnalysis,.analysisPerf').hide();
				$('.analysis').show();
			} else if(this.value == 6){
				$('.analysis,.notAnalysis').hide();
				$('.performance,.analysisPerf').show();
			} else if(this.value == 7){
				$('.analysis,.notAnalysis,.analysisPerf').hide();
				$('.performance').show();
			} else {
				$('.performance,.analysis,.analysisPerf').hide();
				$('.notAnalysis').show();
			}
		});

		var date = "<%=date%>"
        $( "#date" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-3:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            },
			onSelect: function (selected) {
				let dt = new Date(selected);
				dt.setDate(dt.getDate() + 1);
				$("#date1").datepicker("option", "minDate", dt);
        		$('.ui-datepicker-trigger').addClass('btn');
			}
        });
        $('#date').datepicker("setDate", new Date(date.substring(6, 10),Number(date.substring(0, 2)) - 1,date.substring(3, 5)) );
        $('.ui-datepicker-trigger').addClass('btn');

		var date1 = "<%=date1%>"
        $( "#date1" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-3:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            },
			onSelect: function (selected) {
				var dt = new Date(selected);
				dt.setDate(dt.getDate() - 1);
				$("#date").datepicker("option", "maxDate", dt);
        		$('.ui-datepicker-trigger').addClass('btn');
			}
        });
        $('#date1').datepicker("setDate", new Date(date1.substring(6, 10),Number(date1.substring(0, 2)) - 1,date1.substring(3, 5)) );
        $('.ui-datepicker-trigger').addClass('btn');

		$('#anaRepSpin').hide();
		$('#analysisReportIframe').show();
    });
	function openNotAnalysis(){
		$('#analysisIframe').hide();
		$('#analysisIframe').attr('src', '');
		$('#performanceIframe').hide();
		$('#performanceIframe').attr('src', '')
		if($("#company").val() == null || $("#company").val() == ''){
			alert('Please enter Company');
			$("#company").focus();
		} else if($("#type").val() == ''){
			alert('Please Select Type');
			$("#type").focus();
		} else {
			window.location.href = 'sagar_jobs_report.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&date='+$("#date").val()+'&date1='+$("#date1").val();
		}
	}
	function openAnalysis(){
		$('table').hide();
		if($("#company").val() == null || $("#company").val() == ''){
			alert('Please enter Company');
			$("#company").focus();
		} else if($("#type").val() == ''){
			alert('Please Select Type');
			$("#type").focus();
		} else if($("#date").val() == ''){
			alert('Please enter from date');
			$("#date").focus();
		} else if($("#date1").val() == ''){
			alert('Please enter to date');
			$("#date1").focus();
		} else {
			$('#analysisIframe').hide();
		//	$('#analysisIframe').attr('src', 'sagar_jobs_report_analysis.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&date='+$("#date").val()+'&date1='+$("#date1").val()+'&compName='+$( "#company option:selected" ).text());

			if($("#sortBy").val() == '2')
				$('#analysisIframe').attr('src', 'sagar_jobs_report_analysis_1.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&date='+$("#date").val()+'&date1='+$("#date1").val()+'&compName='+$( "#company option:selected" ).text());
			else 
				$('#analysisIframe').attr('src', 'sagar_jobs_report_analysis.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&date='+$("#date").val()+'&date1='+$("#date1").val()+'&compName='+$( "#company option:selected" ).text());

			$('#analysisSpin').show();
		}
	}

	function Performance(){
		$('table').hide();
		if($("#company").val() == null || $("#company").val() == ''){
			alert('Please enter Company');
			$("#company").focus();
		} else if($("#type").val() == ''){
			alert('Please Select Type');
			$("#type").focus();
		} else if($("#date").val() == ''){
			alert('Please enter from date');
			$("#date").focus();
		} else if($("#date1").val() == ''){
			alert('Please enter to date');
			$("#date1").focus();
		} else {
			$('#analysisSpin').show();
			// $('#performanceIframe').show();				
			$('#performanceIframe').attr('src', '');
			if($('#type').val() == 6){
				if($('#sortBy').val() == 1){
					$('#performanceIframe').attr('src', 'sagar_jobs_report_performance.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&catg='+$("#catg").val()+'&billrate='+$('#billrate').val()+'&date='+$("#date").val()+'&date1='+$("#date1").val()+'&compName='+$( "#company option:selected" ).text());
				} else{
					$('#performanceIframe').attr('src', 'sagar_jobs_report_performance_1.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&catg='+$("#catg").val()+'&billrate='+$('#billrate').val()+'&date='+$("#date").val()+'&date1='+$("#date1").val()+'&compName='+$( "#company option:selected" ).text());
				}
			} else if($('#type').val() == 7){
				$('#performanceIframe').attr('src', 'sagar_jobs_report_clientInsights.jsp?action=Search&company='+$("#company").val()+'&type='+$("#type").val()+'&date='+$("#date").val()+'&date1='+$("#date1").val()+'&compName='+$( "#company option:selected" ).text());

			}
		}
	}
	function openAnalysisReport(val, comp, date, date1, headName,catg,billrate) {
		$('#analysisReport .modal-header h5').text(headName);
		$('#analysisReportIframe').hide();
		$('#anaRepSpin').show();
		$('#analysisReport').modal();
		$('#analysisReportIframe').attr('src', val+'.jsp?company='+comp+'&date='+date+'&date1='+date1+'&catg='+catg+'&billrate='+billrate);
	}
	function downloadEXL(){
		let excelName = $("#company option[value='<%=company%>']" ).text() + '_' + $( "#type option[value='<%=type%>']" ).text();
		let sheetName = $("#type option[value='<%=type%>']" ).text();
		downloadExcel(excelName, sheetName);
	}
</script>
<style>	
	#anaRepSpin, #analysisSpin {
		position: absolute;
		top: 45%;
		left: 45%;
		width: 50px;
		height: 50px;
	}
    .spinDiv{
        top: 48%;
        left: 48%;
        position: absolute;
    }
    .tablerow{
        display:none;
    }
    iframe {
        height: calc(100vh - 90px);
        width: 100%;
        border: 0;
		display: none;
    }
    body{
        font-size:14px;
    }
    .btn {
        padding: 2px 8px;
    }::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    .toast {
        position: fixed;
        bottom: 10px;
        right: 10px;
        width: 250px;
    }
    .form-control:focus{
        box-shadow:0 0 0 0.08rem rgba(0, 123, 255, 0.25);
    }
    .btn.focus, .btn:focus {
        box-shadow: 0 0 0 0.1rem rgba(108,117,125,.5);
    }
    .table tbody tr:last-child td{
        border-bottom:1px solid #dee2e6;
    }
    .table tbody tr:first-child th{
        border-top:0px;
    }
   
    .ui-datepicker-trigger{
        position: relative;
        right: 41px;
        top: -2px;
    }
    .ui-datepicker-trigger.btn{
        box-shadow: none !important;
    }
    .ui-datepicker-trigger img{
        width: 20px;
        height: 20px;
    }
	#notAnalysis, .analysis, .performance{
		display: none;
	}
	#analysisReportIframe{
		width: 100%;
		height: 60vh;
		border: 0px;
	}
	#analysisReport .modal-body{
		min-height: 60vh;
	}
    #mainHead {
        height: 31px;
        margin-bottom: 5px;
        border-radius: 5px;
        background: linear-gradient(to right,#0083c5 0,#2cb0f3 80%);
        color: #fff;
        font-size: 13px;
        padding-top: 6px;
        margin: 3px 15px;
    }
    #accuickHomeBtn,#noHomeBtn, #dropBtn{
        display: none;
    }
</style>
</head>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Performance Jobs Report
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid pl-5 pr-0 py-3'>
	
    <form id='myForm' name='myForm'>
	
	<input type=hidden name='action' id='action' value='Search' >
    <div class='d-flex justify-content-end'>
    </div>
	
    <div class="row mx-auto mt-2 mb-3 mr-5 text-center" style="min-width: 600px;">
        <div class="col-12 text-right my-auto pr-0 form-inline d-flex justify-content-center">
        	<label for="date" class="mr-1">Select Company :</label>
            <select type="text" id="company" name="company" class="form-control form-control-sm mr-1" required >

			<%
			rs = ptst1.executeQuery();
			while(rs.next()) out.println("<option value="+rs.getString(1)+">"+rs.getString(2) +"</option>");
			%>

			
            </select>
            <select type="text" id="type" name="type" class="form-control form-control-sm mr-1" required >
				<option value="6">Client Performance</option>
                <option value="1">Requirements</option>
                <option value="2">Submittals</option>
                <option value="3">Interviews</option>
                <option value="4">Offers</option>
				<option value="5">Client Analysis</option>
				<option value="7">Client Insights</option>
            </select>
			<select id="sortBy" name="sortBy" class="form-control form-control-sm mr-1 analysisPerf" required >
                <option value="1">By Jobs Open Date</option>
				<option value="2">By Activity Date</option>
            </select>
			
			<select type="text" id="catg" name="catg" class="form-control form-control-sm mr-1 analysisPerf" required >
				<option value="">All Categories</option>
				<option value="1">IT Category</option>
				<option value="2">Other Category</option>
			</select>
		
			<select type="text" id="billrate" name="billrate" class="form-control form-control-sm mr-1 analysisPerf" required >
				<option value="">All</option>
				<option value="1">Above $50</option>
			</select>
		
			<label for="date" class="ml-3 mb-0">From :</label>
			<div class="" style='width: 20%;max-width: 200px'>
				<input type="text" id="date" name="date" class="form-control form-control-sm" required style='width: 75%'>
			</div>
        	<label for="date1" class="mb-0">to :</label>
			<div class="" style='width: 20%;max-width: 200px'>
				<input type="text" id="date1" name="date1" class="form-control form-control-sm" required style='width: 75%'>
			</div>
          <button type="button" class="btn btn-info btn-sm float-right ml-3 analysis" onclick='openAnalysis()'>Get Data</button>
			
			<button type="button" class="btn btn-info btn-sm float-right ml-3 performance" onclick='Performance()'>Get Data</button>
					
            <button type="submit" class="btn btn-info btn-sm float-right ml-3 notAnalysis" onclick='openNotAnalysis()'>Get Data</button>
			
		</div>
    </div>
	<div class='notAnalysis' style='width: 100%'>
		<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2' onclick='downloadEXL()'>
			Export to Excel
		</a>
	</div>
    </form>
	<div class="spinner-border text-info" id='analysisSpin' style='display: none'></div>
	<iframe src='' class='analysis' id='analysisIframe' style='display: none'></iframe>
	<iframe src='' class='performance' id='performanceIframe' style='display: none'></iframe>

	<% if(company != null && !company.equals("") ) { %>

		<table  cellspacing=2 cellpadding=2 class='table table-sm table-striped' id='sagar_jobs'>
			<thead>
	<% if(type.equals("1")) { %>
		<tr height=25px><th colspan=16> Requirements</th></tr>
            
            <tr height=30px id='theadTrId'><th>No</th><th align=left nowrap>Job OpenDate</th><th  nowrap>Client JobIdD</th><th nowrap>Accuick JobID</th><th nowrap> Job Title</th><th nowrap> # Positions</th><th nowrap>Location</th><th nowrap>BillRate</th><th nowrap>Subs in 24 Hrs</th><th nowrap>Subs in 48 Hrs</th><th nowrap>Total Subs</th><th nowrap>Job Type</th><th nowrap>Job Status</th><th nowrap>Client</th><th nowrap>Qualified (Yes/NO)</th><th nowrap >Recruiter</th></tr>
          </thead>
            <tbody id='tbodyId'>
            <%

               String crdate="", jobid="",jobcatg="",jcodes="", crdate1="", subscount="",shcount="",intcount="", offcount="", badcount="",recr="" ,billrate="",jobtype="", crdate2="",loc="" , subscount1="" , totalsubs="" ;
			   int count=1;

				ptst.setString(1,company);
               rs = ptst.executeQuery();
			   DecimalFormat df = new DecimalFormat("###.00");
			   
               while(rs.next()){

				   crdate=""; jobid=""; jobcatg=""; jcodes=""; crdate1=""; subscount=""; shcount=""; intcount=""; offcount=""; badcount=""; recr=""; recr=""; billrate=""; jobtype="";  loc=""; crdate2=""; subscount1=""; totalsubs="";

				   
				   
				   try{
					crdate =rs.getString(1);
					jobid =rs.getString(3);
					jcodes = rs.getString(7);
					crdate1 = getNextDate(crdate,1);
					crdate2 = getNextDate(crdate,2);

					recr = rs.getString(9);
					recr =getRecruiter(con,recr);
					loc =rs.getString(10) +" ,"+ rs.getString(11);
					jobtype =rs.getString(12);
					billrate ="$"+df.format( rs.getDouble(13));

					mergeids = jobid;

					ptst6 =con.prepareStatement("select mergeid from maxhire.dbo.job_merge where jobid=?");
					ptst6.setString(1,jobid);
					rs1 =ptst6.executeQuery();
					while(rs1.next()) mergeids += ","+ rs1.getString(1);

				//System.out.println("select count(statusid) from test.dbo.accstatuslog where   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) >= '"+crdate+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, status_dt))) <= '"+crdate1+"' and status=11 and statusid in (select id from test.dbo.accopenresumes where jobid in ("+mergeids+")  ) ");
					ptst2 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where   CONVERT(DATETIME,  status_dt) >= '"+crdate+"' and CONVERT(DATETIME,  status_dt) <= '"+crdate1+"' and status=11 and statusid in (select id from test.dbo.accopenresumes where jobid in ("+mergeids+")  ) ");
					rs1 = ptst2.executeQuery();
					if(rs1.next()) subscount = rs1.getString(1);

					ptst2 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where   CONVERT(DATETIME,  status_dt) >= '"+crdate+"' and CONVERT(DATETIME,  status_dt) <= '"+crdate2+"' and status=11 and statusid in (select id from test.dbo.accopenresumes where jobid in ("+mergeids+")  ) ");
					rs1 = ptst2.executeQuery();
					if(rs1.next()) subscount1 = rs1.getString(1);

					ptst2 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where    status=11 and statusid in (select id from test.dbo.accopenresumes where jobid in ("+mergeids+") ) ");
					rs1 = ptst2.executeQuery();
					if(rs1.next()) totalsubs = rs1.getString(1);

					if(jobtype.equals("1")) jobtype="Contract";
					else jobtype="Direct Hire";
					


                   out.println("<tr height=25px>");
				   out.println("<td>"+ count++ +"</td>");
				   out.println("<td nowrap>"+sdf2.format(sdf2.parse(crdate))+"</td>"); // crdate
				   out.println("<td nowrap>"+ rs.getString(2)+"</td>"); // req_number
				   out.println("<td nowrap align=center>"+ jobid+" </td>"); // jobid
				   out.println("<td nowrap>"+ rs.getString(4) +"</td>"); // jobtitle
				   out.println("<td nowrap align=center>"+ rs.getString(6) +"</td>"); // positions
				   
				   out.println("<td nowrap>"+loc+"</td>"); // location
				   out.println("<td nowrap>"+billrate+"</td>"); // billrate
				   out.println("<td nowrap align=center>"+subscount+"</td>"); // subs with in 24 hours
				   out.println("<td nowrap align=center>"+ (Integer.parseInt(subscount1) - Integer.parseInt(subscount)) +"</td>"); // subs with in 24 hour
				   out.println("<td nowrap align=center>"+ totalsubs +" </td>"); // totalsubs
				   out.println("<td nowrap >"+ jobtype +"</td>"); // interview back outs
				   out.println("<td nowrap align=center>"+ rs.getString(5) +"</td>"); //status
				   out.println("<td nowrap align=center>"+ rs.getString(8) +"</td>"); // company
				   out.println("<td nowrap></td>"); // status
				   out.println("<td nowrap>"+recr+"</td>"); // recruiter
				   
				   
				   
				   out.println("</tr>");
				   }catch(Exception e){System.out.println(e); }
				}// end for

                 %>
                

            </tbody>
			<% } %>

	<% if(type.equals("2")) { %>

			<tr height=25px><th colspan=9>Submittals</th></tr>
            
            <tr height=30px id='theadTrId'><th>No</th><th align=left nowrap>Date Submitted</th><th  nowrap>Client JobIdD</th><th nowrap>Accuick JobID</th><th nowrap> Job Title</th><th nowrap>Location</th><th nowrap> Candidate</th><th>Candidate Status</th><th nowrap>Recruiter</th></tr>
          </thead>
            <tbody id='tbodyId'>
			<%
			String jobid="", candid="",reqno="",jobtitle="",loc="", recrid="";
			int count=1;
				ptst.setString(1,company);
				rs = ptst.executeQuery();
				while(rs.next()){
					jobid =rs.getString(3);
					reqno =rs.getString(2);
					jobtitle = rs.getString(4);
					loc = rs.getString(10)+" , "+ rs.getString(11);
					
					mergeids = jobid;

					ptst6 =con.prepareStatement("select mergeid from maxhire.dbo.job_merge where jobid=?");
					ptst6.setString(1,jobid);
					rs1 =ptst6.executeQuery();
					while(rs1.next()) mergeids += ","+ rs1.getString(1);
					

					ptst1  =con.prepareStatement("select first +' '+last, a.status ,a1.status_dt, a1.empid from test.dbo.accopenresumes a , test.dbo.accstatuslog a1 , people p where a.id=a1.statusid and a1.status=11 and p.cid=candid and  jobid in ("+mergeids+") ");
					rs1 =ptst1.executeQuery();
					while(rs1.next()) {

					out.println("<tr height=25px>");
					out.println("<td>"+ count++ +"</td>");

					out.println("<td nowrap>"+sdf2.format(sdf2.parse(rs1.getString(3)))+"</td>");
					out.println("<td>"+ reqno +"</td><td align=center>"+jobid+"</td><td nowrap>"+jobtitle+"</td><td nowrap>"+loc+"</td>");
					out.println("<td nowrap>"+ getName(rs1.getString(1))+"</td><td nowrap>"+ getStatus(rs1.getString(2))+"</td>");
					out.println("<td nowrap>"+getRecruiter1(con,rs1.getString(4))+"</td>");

					out.println("</tr>");
					} // end rs1
				}
			%>

	<% } %>
	<% if(type.equals("3")) { %>

			<tr height=25px><th colspan=15>Interviews</th></tr>
            
            <tr height=30px id='theadTrId'><th>No</th><th align=left nowrap>Date </th><th  nowrap>Client JobIdD</th><th nowrap>Accuick JobID</th><th nowrap> Job Title</th><th> Job Status</th><th nowrap>Location</th><th nowrap>Billrate</th><th nowrap> Candidate</th><th>Phone</th><th>Time</th><th>F2F</th><th nowrap>Interview Status</th><th>Manager</th><th nowrap>Recruiter</th></tr>
          	</thead>
            <tbody id='tbodyId'>
			<%
			String jobid="", candid="",reqno="",jobtitle="",loc="",jobstatus="", statusid="", manager="", intstatus="",recrid="", billrate="";
			DecimalFormat df = new DecimalFormat("###.00");
			int count=1;
				ptst.setString(1,company);
				rs = ptst.executeQuery();
				while(rs.next()){
					manager="";
					jobid =rs.getString(3);
					reqno =rs.getString(2);
					jobtitle = rs.getString(4);
					jobstatus = rs.getString(5);
					loc = rs.getString(10)+" , "+ rs.getString(11);
					billrate ="$"+df.format( rs.getDouble(13));

					mergeids = jobid;

					ptst6 =con.prepareStatement("select mergeid from maxhire.dbo.job_merge where jobid=?");
					ptst6.setString(1,jobid);
					rs1 =ptst6.executeQuery();
					while(rs1.next()) mergeids += ","+ rs1.getString(1);

					ptst2 = con.prepareStatement("select * from interview_details where jobid in ("+mergeids+")  and candid=? order by createdt desc");

					ptst1  =con.prepareStatement("select first +' '+last, a.status ,a1.status_dt,a.id , a.candid,a1.empid from test.dbo.accopenresumes a , test.dbo.accstatuslog a1 , people p where a.id=a1.statusid and a1.status=20 and p.cid=candid and  jobid in ("+mergeids+") ");
					rs1 =ptst1.executeQuery();
					while(rs1.next()) {
					
					statusid = rs1.getString(4);
					candid = rs1.getString(5);
					recrid = rs1.getString(6);

					ptst2.setString(1,candid);
					rs2 =ptst2.executeQuery();
					if(rs2.next()) {
						manager = rs2.getString(6);
						intstatus=rs2.getString(8);
					}


					out.println("<tr height=25px>");
					out.println("<td>"+ count++ +"</td>");

					out.println("<td nowrap>"+sdf2.format(sdf2.parse(rs1.getString(3)))+"</td>");
					out.println("<td>"+ reqno +"</td><td align=center>"+jobid+"</td><td nowrap>"+jobtitle+"</td><td nowrap>"+jobstatus+"</td><td nowrap>"+loc+"</td><td nowrap>"+billrate+"</td>");
					out.println("<td nowrap>"+ getName(rs1.getString(1))+"</td>");
					
					out.println("<td nowrap></td><td nowrap></td><td nowrap></td><td nowrap>"+intstatus+"</td><td nowrap>"+manager+"</td>");
					out.println("<td nowrap>"+getRecruiter1(con,recrid)+"</td>");

					out.println("</tr>");
					} // end rs1
				}
			%>

	<% } %>

	<% if(type.equals("4")) { %>

			<tr height=25px><th colspan=15>Offers</th></tr>
            
            <tr height=30px id='theadTrId'><th>No</th><th align=left nowrap>Offer Date</th><th  nowrap>Client JobIdD</th><th nowrap>Accuick JobID</th><th nowrap> Job Title</th><th nowrap>IT/NON IT</th><th nowrap> Candidate</th><th nowrap>Duration of the contract</th><th nowrap>Start Date</th><th nowrap>End Date</th><th nowrap>Status</th><th nowrap>Manager</th><th nowrap>Pay Rate</th><th nowrap>Bill Rate</th><th nowrap>Comments</th></tr>
			</thead>
            <tbody id='tbodyId'>
			<%
			String jobid="", candid="",reqno="",jobtitle="",loc="", hiredate="",enddate="",accmngr="", billrate="", payrate="";
			int count=1;
				ptst.setString(1,company);
				rs = ptst.executeQuery();
				while(rs.next()){
					jobid =rs.getString(3);
					reqno =rs.getString(2);
					jobtitle = rs.getString(4);
					loc = rs.getString(10)+" , "+ rs.getString(11);

					mergeids = jobid;

					ptst6 =con.prepareStatement("select mergeid from maxhire.dbo.job_merge where jobid=?");
					ptst6.setString(1,jobid);
					rs1 =ptst6.executeQuery();
					while(rs1.next()) mergeids += ","+ rs1.getString(1);

					ptst2 = con.prepareStatement("select billrate,payrate,accmanager, hiredate, estenddate from active_contractor_latest_1 where candid=? order by hiredate desc ");
					ptst1  =con.prepareStatement("select first +' '+last, a.status ,a1.status_dt,candid from test.dbo.accopenresumes a , test.dbo.accstatuslog a1 , people p where a.id=a1.statusid and a1.status in (13,26) and p.cid=candid and jobid in ("+mergeids+") ");
					rs1 =ptst1.executeQuery();
					while(rs1.next()) {

						billrate=""; payrate=""; accmngr="";

						ptst2.setString(1,rs1.getString(4));
						rs2 = ptst2.executeQuery();
						if(rs2.next()) { billrate = rs2.getString(1); payrate = rs2.getString(2); accmngr = rs2.getString(3); hiredate =rs2.getString(4); enddate= rs2.getString(5); }

					if(enddate.indexOf("1900") != -1) enddate ="";
					if(!billrate.equals("")) billrate = "$"+billrate;
					if(!payrate.equals("")) payrate = "$"+payrate;

					out.println("<tr height=25px>");
					out.println("<td>"+ count++ +"</td>");

					out.println("<td nowrap>"+sdf2.format(sdf2.parse(rs1.getString(3)))+"</td>");
					out.println("<td>"+ reqno +"</td><td align=center>"+jobid+"</td><td nowrap>"+jobtitle+"</td><td nowrap>&nbsp;</td>");
					out.println("<td nowrap>"+ getName(rs1.getString(1))+"</td><td>&nbsp;</td><td nowrap>"+ hiredate +"</td><td nowrap>"+enddate+"</td><td nowrap>"+ getStatus(rs1.getString(2))+"</td><td>"+accmngr+"</td><td>"+payrate+"</td><td>"+billrate+"</td><td></td>");
					

					out.println("</tr>");
					} // end rs1
				}
			%>

	<% } %>

	<% if(type.equals("5")) { %>

			<tr height=25px><th colspan=15>Cleint Analysis</th></tr>
		<% } %>

		<% if(type.equals("6")) { %>

			<tr height=25px><th colspan=15>Cleint Performance</th></tr>
		<% } %>

            </table>
      
	<% } %>
    
	

    </div>
	<div class="modal" id="analysisReport">
		<div class="modal-dialog modal-xl">
			<div class="modal-content">

			<div class="modal-header">
				<h5 class="modal-title">Analysis Report</h5>
				<button type="button" class="close" data-dismiss="modal">&times;</button>
			</div>

			<div class="modal-body">
				<iframe src='' class='analysisReportIframe' id='analysisReportIframe' style='display: block'></iframe>
				<div class="spinner-border text-info" id='anaRepSpin'></div>
			</div>

			<div class="modal-footer">
				<button type="button" class="btn btn-danger" data-dismiss="modal">Close</button>
			</div>

			</div>
		</div>
	</div>
	<script>
		document.getElementById('analysisReportIframe').addEventListener( "load", function(e) {
			$('#anaRepSpin').hide();
			$('#analysisReportIframe').show();
		});
		document.getElementById('analysisIframe').addEventListener( "load", function(e) {
			$('#analysisSpin').hide();
			$('#analysisIframe').show();
		});
		document.getElementById('performanceIframe').addEventListener( "load", function(e) {
			$('#analysisSpin').hide();
			$('#performanceIframe').show();
		});
	</script>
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
	if(name != null && !name.equals("null") && !name.equals("")) {
		name = name.toLowerCase().trim();
		if(name.length()>0) value = String.valueOf(name.charAt(0)).toUpperCase()+name.substring(1);
	}
	return value;
}
public String getBillrate(String bill){
	String value="";
	DecimalFormat df = new DecimalFormat("###.00");
			try{
				value ="$"+df.format(bill);
			}catch(Exception e){System.out.println(e);}
	return value;
}
%>