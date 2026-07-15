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

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
<script>
	/*** Handle jQuery plugin naming conflict between jQuery UI and Bootstrap ***/
	$.widget.bridge('uibutton', $.ui.button);
	$.widget.bridge('uitooltip', $.ui.tooltip);
</script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

    <script type="text/javascript" src="./excel1/shim.min.js"></script>

	<script type="text/javascript" src="./excel1/xlsx.full.min.js"></script>

	<script type="text/javascript" src="./excel1/Blob.js"></script>
	<script type="text/javascript" src="./excel1/FileSaver.js"></script>
	<script src="../bs4/custom/js/downloadExcel.js?v=345"></script>
<link href="https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">

<%

	SimpleDateFormat sdf= new SimpleDateFormat("yyyy-MM-dd");
	SimpleDateFormat sdf1 = new SimpleDateFormat("MM-dd-yyyy");
	SimpleDateFormat sdf2= new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null,ptst4=null, ptst5=null,ptst6=null,ptst7=null,ptst8=null,ptst9=null, ptst10=null, ptst11=null, ptst12=null, ptst13=null, ptst14=null, ptst15=null, ptst16=null, ptst17=null,ptst18=null;

    ResultSet rs = null,rs1=null,rs2=null;

	String company = request.getParameter("company");
	String compName = request.getParameter("compName");
	String date=request.getParameter("date");
	String date1=request.getParameter("date1");
	
	if(company == null ) company="";
	if(compName == null ) compName="";
	if(date == null ) date="01-01-2020";
	if(date1 == null ) date1="12-09-2020";

	String mergeids="";
	int offcount=0;
	String query = " j.deleteflag=0 and j.status != '0: Canceled'  and  j.notworking !=1 and j.status != 'Pipeline'";

    try{
        con = db.getConnection();
		//ptst = con.prepareStatement("select j.dateenter, req_number, reference, job_title, status,positions, jcodes_id, compname,jobscounselor, jobscity,jobsstate,jobdirecthire,jobconttargbill from jobs j , company c  where j.id=? and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' order by dateenter desc");

		ptst = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.status != '0: Canceled' and j.notworking=0 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst9 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.status = '0: Canceled' and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");


		ptst17 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and  j.notworking=1 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst1 = con.prepareStatement("select sum(positions) from jobs j , company c  where j.deleteflag=0 and j.status != '0: Canceled' and j.notworking=0 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");

		ptst2 = con.prepareStatement("select count(reference) from jobs j , company c  where j.deleteflag=0 and j.status != '0: Canceled' and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and j.status=? ");
		
		//1sub
		ptst3 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled' and j.notworking=0 and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)=1 ");

		// 2+ subs
		ptst4 = con.prepareStatement("select jobid  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where   j.deleteflag=0  and j.status != '0: Canceled' and j.notworking=0 and  j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, dateenter))) >= '"+date +"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 group by jobid having count(jobid)>=2 ");

		// jobs with subs
		ptst5 = con.prepareStatement("select count(distinct a.jobid)  from  test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.status != '0: Canceled' and j.notworking=0 and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and jobid  in(select jobid from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled' and j.notworking=0  and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status=11 and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		//out.println("select ( select count(distinct a.jobid)  from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  a1.statusid=a.id and a1.status in (11) ) - (select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (14,13,20,23,27,26,19) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		// zero shortlist
		ptst15 = con.prepareStatement("select ( select count(distinct a.jobid)  from  test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where  j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and  a1.statusid=a.id and a1.status in (11) ) - (select count(distinct jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.deleteflag=0 and j.status != '0: Canceled' and j.reference=a.jobid and a1.statusid=a.id and j.id="+company+" and  a1.status in (14,13,20,23,27,26,19) and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"')");

		
		// total subs , total interviews , interview backouts, offer, offerbackout

		ptst6 = con.prepareStatement("select count(jobid) from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j  where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0 and a1.statusid=a.id and j.id="+company+" and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=?");

		 ptst7 = con.prepareStatement("select count(statusid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		 ptst18 = con.prepareStatement("select count(distinct jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0  and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  <=  DATEADD(day, 1,j.dateenter)") ;

		// shortlist(subs with in 24 hours)
		  ptst10 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where status=14 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0 and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  <=  DATEADD(day, 1,j.dateenter))") ;

		// subs after 24 hours
		  ptst11 = con.prepareStatement("select count(jobid)  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled'  and j.notworking=0 and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11 and    status_dt  >  DATEADD(day, 1,j.dateenter)") ;

		  // shortlist(subs after 24 hours)
		  ptst12 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where status=14 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0 and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  >  DATEADD(day, 1,j.dateenter))") ;

		  // interview(subs with in 24 hours)
		  ptst13 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where status=20 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0 and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  <=  DATEADD(day, 1,j.dateenter))") ;

		  //interview(subs after 24 hours)
		  ptst14 = con.prepareStatement("select count(statusid) from test.dbo.accstatuslog where status=20 and statusid in(select a.id  from test.dbo.accstatuslog a1, test.dbo.accopenresumes a , jobs j   where j.reference=a.jobid and j.status != '0: Canceled' and j.notworking=0 and a1.statusid=a.id and j.id="+company+" and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and   CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' and a1.status=11  and    status_dt  >  DATEADD(day, 1,j.dateenter))") ;



		 // no of subs allowed
		 ptst8 = con.prepareStatement("select sum(j.user5_numeric) from jobs j , company c  where j.deleteflag=0 and j.status != '0: Canceled' and j.notworking=0 and j.id="+company+" and j.id=c.id and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) >= '"+date+"' and  CONVERT(DATETIME, FLOOR(CONVERT(FLOAT, j.dateenter))) <= '"+date1+"' ");



        
	}catch(Exception e){System.out.println(e); }
%>
<script>

    function downloadEXL() {
		let excelName = '<%=compName%>_Performance';
		let sheetName = "Sheet JS";
		downloadExcel(excelName, sheetName);
    }
	function getJobsOpenInsi(){
		$("#jobOpening .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_jobs_open.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>', function (data) {
			if (data != '' && data.length > 0) {
				let jobOpEle =``;
				for (let jobOpI = 0; jobOpI < data.length; jobOpI++) {
					let perCount = '';
					let name = (data[jobOpI].total) ? data[jobOpI].total : `Jobs released between `+ data[jobOpI].name;
					
					if(data[jobOpI].per && data[jobOpI].count){
						perCount= data[jobOpI].per + `% (<span class="btn-link" onclick="openModal('jobOpening','` + name + `')">` + data[jobOpI].count.split('/')[0] + `</span> /` + data[jobOpI].count.split('/')[1] + `)`;
					} else if(data[jobOpI].count) {
						perCount= `<span class="btn-link" onclick="openModal('jobOpening','` + name + `')">`+data[jobOpI].count.split('/')[0] + `</span> /`+data[jobOpI].count.split('/')[1] + ``;
					}
					jobOpEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0"> ` + name + ` </label>
						<span>` + perCount + `</span>
					</li>`;						
				}
				$("#jobOpening .tableBody").html(`<ul class="list-group list-group-flush">` + jobOpEle + `</ul>`);
			}
			else {
				$("#jobOpening .tableBody").html("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#jobOpening .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});
	}
	function getLocationInsi() {		
		let jcodes = ($('#categoryNames').val()) ? $('#categoryNames').val() : '';
		$("#location .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_states.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&jcodes='+ jcodes, function (data) {
			if (data != '' && data.length > 0) {
				let locaEle =``;
				for (let locaI = 0; locaI < data.length; locaI++) {
					locaEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0"> ` + data[locaI].state + ` </label>
						<span class="btn-link" onclick="openModal('location','` + data[locaI].state + `')">` + data[locaI].count + `</span>
					</li>`;						
				}
				$("#location .tableBody").html(`<ul class="list-group list-group-flush">` + locaEle + `</ul>`);
			}
			else {
				$("#location .tableBody").html("<div >" + 'No Data Found' + "</div>");
			}
			
		})
		.fail(function() { 
			$("#location .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});
	}
	function getJobTitlesInsi() {
		$("#job .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.ajax({
			url: 'json/insight_jobtitles.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>',
			success: function(resp){
				let data = JSON.parse(resp);
				if (data != '' && data.length > 0) {
					let jobEle =``;
					for (let jobI = 0; jobI < data.length; jobI++) {
						jobEle += `<tr><td>` + data[jobI].topPos + `(<span class="btn-link" onclick="openModal('job','` + data[jobI].topPos + `')">` + data[jobI].topPosCount + `</span>)</td>
						<td>` + data[jobI].mostOpen + `(<span class="btn-link" onclick="openModal('job','` + data[jobI].mostOpen + `','` + data[jobI].mostOpenCount + `')">` + data[jobI].mostOpenCount + `</span>)</td></tr>`;						
					}
					$("#job .tableBody").html(`<table class='table table-sm'><thead><tr><th>Top Position Titles</th><th>Jobs with Most Openings</th></tr></thead><tbody>` + jobEle + `</tbody></table>`);
				}
				else {
					$("#job .tableBody").html("<div >" + 'No Data Found' + "</div>");
				}
			},
			error: function () {
				$("#job .tableBody").html(`<div class="text-center text-danger pt-4">Error occurred</div>`);
			}
		});	
	}
	
	function getMspActivities() {
		let msp_owner = '';
		let tempText ='All';
		if(!($("#allActCheck").prop("checked")) && $("#mspActNames .subChecks input:checkbox:checked").length){
			let tempArr = [];
			$("#mspActNames .subChecks input:checkbox:checked").each(function() { 
                tempArr.push($(this).val()); 
            });
			msp_owner = tempArr.join('::');
			tempText = tempArr[0].replace(",","");
			if(tempArr.length >1 ){
				tempText += '(' + tempArr.length + ')';
			}
		} else {
			$("#allActCheck").prop("checked", true);
		}
		$('#mspActNames .dropdown-toggle').text(tempText);
		$("#mspActivity .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_msp_activity.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&msp_owner='+ msp_owner, function (data) {
			if (data != '' && data.length > 0) {
				let mspEle =``;
				for (let mspI = 0; mspI < data.length; mspI++) {
					let perCount = '';
					if(data[mspI].per && data[mspI].count){
						perCount= data[mspI].per + `% (<span class="btn-link" onclick="openModal('mspActivity','` + data[mspI].name + `')">` + data[mspI].count.split('/')[0] + `</span> /`+data[mspI].count.split('/')[1] + `)`;
					} else if(data[mspI].count) {
						perCount= `<span class="btn-link" onclick="openModal('mspActivity','` + data[mspI].name + `')">` + data[mspI].count.split('/')[0] + `</span> /`+data[mspI].count.split('/')[1] + `</span>`;
					}
					mspEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0">` + data[mspI].name + ` </label>
						<span>` + perCount + `</span>
					</li>`;						
				}
				$("#mspActivity .tableBody").html(`<ul class="list-group list-group-flush">` + mspEle + `</ul>`);
			}
			else {
				$("#mspActivity .tableBody").html("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#mspActivity .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});		
	}
	function getMspShortlist() {
		let msp_owner = '';
		let tempText = 'All';
		if(!($("#allShortCheck").prop("checked"))  && $("#mspShortNames .subChecks input:checkbox:checked").length){
			let tempArr = [];
			$("#mspShortNames .subChecks input:checkbox:checked").each(function() { 
                tempArr.push($(this).val()); 
            });
			msp_owner = tempArr.join('::');
			tempText = tempArr[0].replace(",","");
			if(tempArr.length >1 ){
				tempText += '(' + tempArr.length + ')';
			}
		} else {
			$("#allShortCheck").prop("checked", true);
		}
		$('#mspShortNames .dropdown-toggle').text(tempText);
		$("#shortlist .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_msp_shortlist.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&msp_owner='+msp_owner+'&pass24='+$('[name="msp24Hours"]:checked').val(), function (data) {
			if (data != '' && data.length > 0) {
				let shortEle =``;
				for (let shortI = 0; shortI < data.length; shortI++) {
					let perCount = '';
					if(data[shortI].per && data[shortI].count){
						perCount= data[shortI].per + `% (<span class="btn-link" onclick="openModal('shortlist','` + data[shortI].name + `')">` + data[shortI].count.split('/')[0] + `</span> / ` + data[shortI].count.split('/')[1] + `)`;
					} else if(data[shortI].count) {
						perCount= `<span class="btn-link" onclick="openModal('shortlist','` + data[shortI].name + `')">` + data[shortI].count.split('/')[0] + `</span> / ` + data[shortI].count.split('/')[1];
					}
					shortEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0">` + data[shortI].name + ` </label>
						<span>` + perCount + `</span>
					</li>`;						
				}
				$("#shortlist .tableBody").html(`<ul class="list-group list-group-flush">` + shortEle + `</ul>`);
				setTimeout(() => {
					$('.clearDrop').click(function(){
						$(this).parent().parent().find('input').prop("checked", false);
					});
				}, 200);
			}
			else {
				$("#shortlist .tableBody").append("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#shortlist .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});
	}
	function getJobShortlist() {
		let msp_owner = '';
		let tempText = 'All';
		if(!($("#allJobShortCheck").prop("checked"))  && $("#jobShortNames .subChecks input:checkbox:checked").length){
			let tempArr = [];
			$("#jobShortNames .subChecks input:checkbox:checked").each(function() { 
                tempArr.push($(this).val()); 
            });
			msp_owner = tempArr.join('::');
			tempText = tempArr[0].replace(",","");
			if(tempArr.length >1 ){
				tempText += '(' + tempArr.length + ')';
			}
		} else {
			$("#allJobShortCheck").prop("checked", true);
		}
		$('#jobShortNames .dropdown-toggle').text(tempText);
		$("#jobShortlist .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$("#jobShortlist .tableBody").html('');
		 $.getJSON('json/insight_job_shortlist.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&msp_owner='+msp_owner+'&pass24='+$('[name="job24Hours"]:checked').val(), function (data) {
		 	if (data != '' && data.length > 0) {
				let shortEle =``;
		 		for (let shortI = 0; shortI < data.length; shortI++) {
		 			let perCount = '';
					if(data[shortI].per && data[shortI].count){
					perCount= data[shortI].per + `% (<span class="btn-link" onclick="openModal('jobShortlist','` + data[shortI].name + `')">` + data[shortI].count.split('/')[0] + `</span> / ` + data[shortI].count.split('/')[1] + `)`;
		 			} else if(data[shortI].count) {
						perCount= `<span class="btn-link" onclick="openModal('jobShortlist','` + data[shortI].name + `')">` + data[shortI].count.split('/')[0] + `</span> / ` + data[shortI].count.split('/')[1];
					}
		 			shortEle += `<li class="list-group-item py-2">
		 				<label class="font-weight-bold mb-0">` + data[shortI].name + ` </label>
		 				<span>` + perCount + `</span>
		 			</li>`;						
		 		}
		 		$("#jobShortlist .tableBody").html(`<ul class="list-group list-group-flush">` + shortEle + `</ul>`);
					setTimeout(() => {
						$('.clearDrop').click(function(){
							$(this).parent().parent().find('input').prop("checked", false);
						});
					}, 200);
			}
		 	else {
		 		$("#jobShortlist .tableBody").append("<div >" + 'No Data Found' + "</div>");
		 	}
		 })
		 .fail(function() { 
		 	$("#jobShortlist .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		 });
	}
	function get1stSub() {
		$("#sub1st .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_1stsub.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>', function (data) {
			if (data != '' && data.length > 0) {
				let shortEle =``;
				for (let shortI = 0; shortI < data.length; shortI++) {
					shortEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0">% of ` + data[shortI].name + ` </label>
						<span>` + data[shortI].per + `% (<span class="btn-link" onclick="openModal('sub1st','` + data[shortI].name + `')">` + data[shortI].count.split('/')[0] + `</span> / ` + data[shortI].count.split('/')[1] + `)</span>
					</li>`;						
				}
				$("#sub1st .tableBody").html(`<ul class="list-group list-group-flush">` + shortEle + `</ul>`);
			}
			else {
				$("#sub1st .tableBody").append("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#sub1st .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});
	}
	function get2ndSub(){
		$("#sub2nd .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_2ndsub.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>', function (data) {
			if (data != '' && data.length > 0) {
				let shortEle =``;
				for (let shortI = 0; shortI < data.length; shortI++) {
					shortEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0">% of ` + data[shortI].name + ` </label>
						<span>` + data[shortI].per + `% (<span class="btn-link" onclick="openModal('sub2nd','` + data[shortI].name + `')">` + data[shortI].count.split('/')[0] + `</span> / ` + data[shortI].count.split('/')[1] + `)</span>
					</li>`;						
				}
				$("#sub2nd .tableBody").html(`<ul class="list-group list-group-flush">` + shortEle + `</ul>`);
			}
			else {
				$("#sub2nd .tableBody").append("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#sub2nd .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});
	}
	function getMspActNames() {
		$.ajax({
			url: 'json/insight_mspnames.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>',
			success: function(result){
				$('#mspActNames').html('');
				$('#mspShortNames').html('');
				$('#jobShortNames').html('');
				let response = JSON.parse(result.trim());
				let mspActEle = `<div style="height: 35px;"><button type="button" class="btn btn-link float-right pb-2 clearDrop">Clear</button></div>
					<div class="form-check ml-2">
						<label class="form-check-label">
						<input type="checkbox" class="form-check-input" id="allActCheck" name="mspActNames" value="All">All
						</label>
					</div>
					<div class='subChecks'>`;
				let mspShortEle = `<div style="height: 35px;"><button type="button" class="btn btn-link float-right pb-2 clearDrop">Clear</button></div>
					<div class="form-check ml-2">
						<label class="form-check-label">
						<input type="checkbox" class="form-check-input" id="allShortCheck" name="mspActNames" value="All">All
						</label>
					</div>
					<div class='subChecks'>`;
				let jobShortEle = `<div style="height: 35px;"><button type="button" class="btn btn-link float-right pb-2 clearDrop">Clear</button></div>
					<div class="form-check ml-2">
						<label class="form-check-label">
						<input type="checkbox" class="form-check-input" id="allShortCheck" name="mspActNames" value="All">All
						</label>
					</div>
					<div class='subChecks'>`;
				for (let msI = 0; msI < response.length; msI++) {
					mspActEle += `<div class="form-check ml-2">
						<label class="form-check-label">
						<input type="checkbox" class="form-check-input" name="mspActNames" value="`+response[msI]+`">`+response[msI].replace(",","")+`
						</label>
					</div>`;
					mspShortEle += `<div class="form-check ml-2">
						<label class="form-check-label">
						<input type="checkbox" class="form-check-input" name="mspShortNames" value="`+response[msI]+`">`+response[msI].replace(",","")+`
						</label>
					</div>`;
					jobShortEle += `<div class="form-check ml-2">
						<label class="form-check-label">
						<input type="checkbox" class="form-check-input" name="jobShortNames" value="`+response[msI]+`">`+response[msI].replace(",","")+`
						</label>
					</div>`;
				}
				mspActEle += '</div>' ;
				mspShortEle += '</div>' ;
				$('#mspActNames').html(`<div class="dropdown">
					<button type="button" class="btn btn-outline-secondary btn-sm dropdown-toggle" data-toggle="dropdown">
					All
					</button>
					<div class="dropdown-menu">
					` + mspActEle + `
					</div>
				</div>`);
				$('#mspShortNames').html(`<div class="dropdown">
					<button type="button" class="btn btn-outline-secondary btn-sm dropdown-toggle" data-toggle="dropdown">
					All
					</button>
					<div class="dropdown-menu">
					` + mspShortEle + `
					</div>
				</div>`);
				$('#jobShortNames').html(`<div class="dropdown">
					<button type="button" class="btn btn-outline-secondary btn-sm dropdown-toggle" data-toggle="dropdown">
					All
					</button>
					<div class="dropdown-menu">
					` + jobShortEle + `
					</div>
				</div>`);
				$("#allActCheck").prop("checked", true);
				$("#allShortCheck").prop("checked", true);
				$("#allJobShortCheck").prop("checked", true);
				getMspActivities();
				getMspShortlist();
				setTimeout(() => {
					loadDropFunctions();
				}, 500);
			}
		});
	}
	function getCategoryNames() {
		$.ajax({
			url: 'json/insight_jobcatg.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>',
			success: function(result){
				$('#categoryNames').html('<option selected value="">All</option>');
				let categoryNames = JSON.parse(result.trim());
				for (let cnI = 0; cnI < categoryNames.length; cnI++) {
					$('#categoryNames').append('<option value="'+categoryNames[cnI].code+'">'+categoryNames[cnI].name+'</option>');
				}
			}
		});		
	}
	function loadDropFunctions(){
		$('.dropdown-menu').click(function(e) {
			e.stopPropagation();
		});
		$("#allActCheck").change(function () {
			$("#mspActNames .subChecks input:checkbox").prop('checked', $(this).prop("checked"));
		});
		$("#allShortCheck").change(function () {
			$("#mspShortNames .subChecks input:checkbox").prop('checked', $(this).prop("checked"));
		});
		$("#allJobShortCheck").change(function () {
			$("#jobShortNames .subChecks input:checkbox").prop('checked', $(this).prop("checked"));
		});
		$("#mspActNames .subChecks input:checkbox").change(function () {
			if($("#mspActNames .subChecks input:checkbox").length == $("#mspActNames .subChecks input:checkbox:checked").length) {
				$("#allActCheck").prop("checked", true);
			} else {
				$("#allActCheck").prop("checked", false);
			}
		});
		$("#mspShortNames .subChecks input:checkbox").change(function () {
			if($("#mspShortNames .subChecks input:checkbox").length == $("#mspShortNames .subChecks input:checkbox:checked").length) {
				$("#allShortCheck").prop("checked", true);
			} else {
				$("#allShortCheck").prop("checked", false);
			}
		});
		$("#jobShortNames .subChecks input:checkbox").change(function () {
			if($("#jobShortNames .subChecks input:checkbox").length == $("#jobShortNames .subChecks input:checkbox:checked").length) {
				$("#allJobShortCheck").prop("checked", true);
			} else {
				$("#allJobShortCheck").prop("checked", false);
			}
		});
		

	}
	function getRelation() {
		$("#relationship .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_relationship.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>', function (data) {
			if (data != '' && data.length > 0) {
				// class="btn-link" onclick="openModal('relationship','` + data[relI].name + `')"
				let shortEle =``;
				for (let relI = 0; relI < data.length; relI++) {
					shortEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0">` + data[relI].name + ` </label>
						<span ><span class="btn-link" onclick="openModal('sub2nd','` + data[relI].name + `')">` + data[relI].per.split('/')[0] + `</span> / ` + data[relI].per.split('/')[1] + `</span>
					</li>`;
				}
				$("#relationship .tableBody").html(`<ul class="list-group list-group-flush">` + shortEle + `</ul>`);
			}
			else {
				$("#relationship .tableBody").append("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#relationship .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});
	}
	
	function getShortSub() {
		$("#subsShortlist .tableBody").html(`<div class="spinner-border text-info"></div>`);
		$.getJSON('json/insight_subs_shortlist.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>', function (data) {
			if (data != '' && data.length > 0) {
				let mspEle =``;
				for (let mspI = 0; mspI < data.length; mspI++) {
					mspEle += `<li class="list-group-item py-2">
						<label class="font-weight-bold mb-0">` + data[mspI].name + ` </label>
						<span>` + data[mspI].per + `% (<span class="btn-link" onclick="openModal('subsShortlist','` + data[mspI].name + `', '` + data[mspI].toPass + `')">` + data[mspI].count.split('/')[0] + `</span> / <span title="Total Submitted Jobs">` + data[mspI].count.split('/')[1] + `</span>)` + `</span>
					</li>`;						
				}
				$("#subsShortlist .tableBody").html(`<ul class="list-group list-group-flush">` + mspEle + `</ul>`);
				$('[title]').tooltip();
			}
			else {
				$("#subsShortlist .tableBody").html("<div >" + 'No Data Found' + "</div>");
			}
		})
		.fail(function() { 
			$("#subsShortlist .tableBody").html(`<div class="text-center text-danger pt-4">An Error occurred.</div>`);
		});		
	}
	$(document).ready(function(){
		getJobsOpenInsi();
		getJobShortlist();
		getLocationInsi();
		getJobTitlesInsi();
		get1stSub();
		get2ndSub();
		getMspActNames();
		getRelation();
		getShortSub();
		getCategoryNames();
		document.getElementById('modalIframe').addEventListener( "load", function(e) {
			$('#modalSpin').hide();
			$('#modalIframe').show();
		});
		
		$('#shortlist .drop24 input[type=radio]').change(function() {
			$(this).closest('.drop24').find('.dropdown-toggle').text($(this).parent().text())
			getMspShortlist();
		});
		
		$('#jobShortlist .drop24 input[type=radio]').change(function() {
			$(this).closest('.drop24').find('.dropdown-toggle').text($(this).parent().text())
			getJobShortlist();
		});
	});
	function openModal(key, subText, toPass) {
		$('#subText').text(subText);
		let param = '';
		$('#modalIframe').attr('src', '');
		$('#modalSpin').show();
		$('#modalIframe').hide();
		switch (key) {
			case 'subsShortlist':
				$('#mainText').text('Subs that Shortlist');
				$('#modalIframe').attr('src', 'insight/subsShortlist.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&subs='+toPass);
				break;
			case 'mspActivity':
				$('#mainText').text('MSP Activity insights');
				$('#modalIframe').attr('src', 'insight/mspActivity.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&');
				break;
			case 'jobOpening':
				$('#mainText').text('Job Opening Insights');
				$('#modalIframe').attr('src', 'insight/jobOpening.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&');
				break;
			case 'shortlist':
				$('#mainText').text('Shortlist Insights');
				$('#modalIframe').attr('src', 'insight/shortlist.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&');
				break;
			case 'location':
				let ctgy = $('#categoryNames').val();
				if(ctgy == 'All'){
					ctgy = '';
				}
				$('#mainText').text('Location Insights');
				$('#modalIframe').attr('src', 'insight/location.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&state='+subText+'&jcodes='+ctgy);
				break;
			case 'job':
				$('#mainText').text('Job Insights');
				$('#modalIframe').attr('src', 'insight/job.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&title='+subText+'&count='+toPass);
				break;
			case 'sub1st':
				$('#mainText').text('1st Sub Insights');
				$('#modalIframe').attr('src', 'insight/sub1st.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&');
				break;
			case 'sub2nd':
				$('#mainText').text('2nd Sub Insights');
				$('#modalIframe').attr('src', 'insight/sub2nd.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&');
				break;
			case 'relationship':
				$('#mainText').text('Relationship Jobs');
				$('#modalIframe').attr('src', 'insight/relationship.jsp?company=<%=company%>&date=<%=date%>&date1=<%=date1%>&');
				break;

			default:
				break;
		}
		$('#popUp').modal('show');
	}
</script>

<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
	body {
		font-family: 'Nunito Sans', sans-serif !important;
		font-weight: 600;
		font-size: 11px
	}
	.container-fluid{
		background-color: #eeeeee;
		min-height: 100vh;
	}
	.gridItem {
		box-shadow: 0 0 2px 0 #9DAABF;
		background-color: white;
		border-radius: 4px;
		margin: 15px;
	}
	hr{
		margin: 0 !important
	}
	h2 {
		font-family: 'Nunito Sans', sans-serif;
		font-size: 12px !important;
		font-weight: 900;
		margin: 10px 10px -8px 10px;
		height: 25px;
		color: #354053;
		text-transform: uppercase;
		cursor: context-menu;
		text-align: center;
		letter-spacing: 0.75px;
	}
	td, th {
		border-bottom: 1px solid #dddddd;
		text-align: left;
		padding: 5px !important;
		font-size: 12px;
		font-weight: 600;
		font-family: 'Nunito Sans', sans-serif;
		color: #354053;
		cursor: context-menu;
	}
	th {
		white-space: nowrap !important;
		position: sticky;
		top: -1px;
		background-color: #F7F9FB;
		color: #354053;
		font-family: 'Nunito Sans', sans-serif !important;
		font-size: 12px !important;
		font-weight: bolder;
	}
	td{
		cursor: pointer;
	}
	tbody tr:hover, tbody tr.bgtr{
		background-color: #F7F9FB !important;
	}
	.tableBody {
		width: 100%;
		min-height: 180px;
		max-height: 325px;
		border: 0;
		height: calc(50vh - 70px);
		overflow: auto;
	}
	.spinner-border{
		position: relative;
		top: 40%;
		left: 45%;
	}
	.list-group-item label{
		width: 150px;
		font-size: 12px;
	}
	#jobOpening .list-group-item label{
		width: 230px
	}
	#subsShortlist .list-group-item label {
		width: 210px;
	}
	
    .syncImg {
        width: 14px;
        transition: all .2s ease-in-out; 
        cursor:pointer;
    }
	
    .syncImg:hover{
        transform: scale(1.2) rotate(180deg) ;
        -moz-transform: scale(1.2) rotate(180deg);
        -webkit-transform: scale(1.2) rotate(180deg);
    }
	#mspActNames button.dropdown-toggle, #mspShortNames button.dropdown-toggle, #jobShortNames button.dropdown-toggle, .drop24 button.dropdown-toggle {
		height: 22px;
		font-size: 11px;
		margin-top: 5px;
		padding: 2px 2px;
		width: 115px;
	}
	.drop24 button.dropdown-toggle {
		width: 85px !important;
		margin-right: 5px
	}
	#categoryNames {
		height: 22px;
		font-size: 11px;
		margin-top: 5px;
		padding-top: 2px;
		width: 130px;
	}
	.goBtn{
		height: 22px;
		font-size: 11px;
		margin-top: 5px;
		padding: 3px 6px !important;
	}
	
    iframe{
        border: 0;
        width: 100%;
    }
    #modalIframe{
        height: calc(100vh - 175px);
    }
	.btn-link{
		cursor: pointer;
	}
	#msp24Hours, #job24Hours{
		width: 70px;
		padding-top: 0;
		height: 22px;
		margin-top: 6px;
		margin-right: 6px;
	}
	.dropdown-menu {
		height: 250px;
		overflow: auto;
		width: 200px;
	}
	.drop24 
	.dropdown-menu {
		height: auto;
		width: 120px;
		min-width: 120px;
	}
	.modal-body{
		min-height: calc(100vh - 175px);
	}
	#modalSpin {
		position: absolute;
		top: 45%;
		left: 45%;
		width: 40px;
		height: 40px;
	}
	.form-check-label{
		font-size: 11px;
	}
	/* span.drop24 {
		height: 33px;
		display: block;
		border-bottom: 1px solid rgba(0,0,0,.125);
	} */
</style>
<body class='mr-3'>
   <div class='container-fluid p-3'>
		<div class='row mx-0'>
			<div class='col-12 col-lg-6 px-0' id='subsShortlist'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>Subs that Shortlist(%jobs)</h2>
						<img class="syncImg" onclick="getShortSub()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='mspActivity'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>MSP Activity insights (%shortlist)</h2>
						<div class="d-flex">
							<span id="mspActNames" name="mspActNames"></span>
							<button class="btn btn-outline-secondary btn-sm p-0 goBtn ml-2" onclick="getMspActivities()">Go</button>
						</div>
						<img class="syncImg" onclick="getMspActivities()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='jobOpening'>
				<div class='gridItem'>
				<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
					<h2>Job Opening Insights</h2>
					<img class="syncImg" onclick="getJobsOpenInsi()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
				</div>
				<hr>
				<div class='tableBody'>
					<div class="spinner-border text-info"></div>
				</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='shortlist'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>Subs Shortlist (%shortlisted)</h2>
						<div class="d-flex">
							<span class='drop24'>
								<div class="dropdown">
									<button type="button" class="btn btn-outline-secondary btn-sm dropdown-toggle float-right mr-2" data-toggle="dropdown">
									All Subs
									</button>
									<div class="dropdown-menu">
										<div class="form-check ml-2">
											<label class="form-check-label">
												<input type="radio" class="form-check-input" name="msp24Hours" value="" checked>All Subs
											</label>
										</div>
										<div class="form-check ml-2">
											<label class="form-check-label">
												<input type="radio" class="form-check-input" name="msp24Hours" value="below24">Subs < 24 Hrs
											</label>
										</div>
										<div class="form-check ml-2">
											<label class="form-check-label">
												<input type="radio" class="form-check-input" name="msp24Hours" value="above24">Subs > 24 Hrs
											</label>
										</div>
									</div>
								</div>
							</span>
							<span id="mspShortNames" name="mspShortNames" ></span>
							<button class="btn btn-outline-secondary btn-sm p-0 goBtn ml-2" onclick="getMspShortlist()">Go</button>
						</div>
						<img class="syncImg" onclick="getMspShortlist()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='job'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>Job Insights</h2>
						<img class="syncImg" onclick="getJobTitlesInsi()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>					
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='jobShortlist'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>Jobs Shortlist (%shortlisted)</h2>						
						<span class='drop24'>
							<div class="dropdown">
								<button type="button" class="btn btn-outline-secondary btn-sm dropdown-toggle float-right mr-2" data-toggle="dropdown">
								All Subs
								</button>
								<div class="dropdown-menu">
									<div class="form-check ml-2">
										<label class="form-check-label">
											<input type="radio" class="form-check-input" name="job24Hours" value="" checked>All Subs
										</label>
									</div>
									<div class="form-check ml-2">
										<label class="form-check-label">
											<input type="radio" class="form-check-input" name="job24Hours" value="below24">Subs <  24 Hrs
										</label>
									</div>
									<div class="form-check ml-2">
										<label class="form-check-label">
											<input type="radio" class="form-check-input" name="job24Hours" value="above24">Subs > 24 Hrs
										</label>
									</div>
								</div>
							</div>
						</span>
						<div class="d-flex">
							<span id="jobShortNames" name="jobShortNames" ></span>
							<button class="btn btn-outline-secondary btn-sm p-0 goBtn ml-2" onclick="getJobShortlist()">Go</button>
						</div>
						<img class="syncImg" onclick="getJobShortlist()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>	
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='sub1st'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>1st Sub Insights</h2>
						<img class="syncImg" onclick="get1stSub()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='sub2nd'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>2nd Sub Insights</h2>
						<img class="syncImg" onclick="get2ndSub()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='relationship'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>Relationship Jobs</h2>
						<img class="syncImg" onclick="getRelation()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>
					</div>
				</div>
		
			</div>
			<div class='col-12 col-lg-6 px-0' id='location'>
				<div class='gridItem'>
					<div class='tableHead d-flex justify-content-between ml-2 mr-3 my-1'>
						<h2>Location Insights</h2>
						<select class="form-control form-control-sm mr-2" id="categoryNames" name="categoryNames" onchange="getLocationInsi()"></select>
						<img class="syncImg" onclick="getLocationInsi()" src='../bs4/fontawesome/svgs/solid/sync_grey.svg'>
					</div>
					<hr>
					<div class='tableBody'>
						<div class="spinner-border text-info"></div>				
					</div>
				</div>
		
			</div>
			
		</div>
    </div>
	
    <div class="modal" id="popUp">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title"><span id='mainText'></span> - <span id='subText'></span></h5>
                <button type="button" class="close" data-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">			
				<div class="spinner-border text-info" id='modalSpin' style='display: none'></div>
               <iframe name='modalIframe' id='modalIframe'></iframe>
            </div>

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