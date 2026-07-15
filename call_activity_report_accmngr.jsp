<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../Log/Log.jsp"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title> Call Activity Report </title>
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

<%

String Username = (String)session.getAttribute("Username");
if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");


    String date =request.getParameter("date");
	String filter = request.getParameter("accmngr");
	String action = request.getParameter("action");
	String fromDate = request.getParameter("fromDate");
	String toDate = request.getParameter("toDate");

	DataBase db = DataBase.getInstance();
    Connection con = null;
    PreparedStatement ptst=null,ptst1=null,ptst2=null,ptst3=null, ptst4=null;
    ResultSet rs = null,rs1=null,rs2=null;
	ArrayList <String> users = new ArrayList<String>();
	String userids="";

    try{
        con = db.getConnection();
       ptst = con.prepareStatement("select catgid,catgname,toemails from callreport_catg where deleteflag=0");
	   ptst1 = con.prepareStatement("select distinct m.fullname,c.recr,m.username from callreport_details c , mhusers m, userpermissions u  where c.recr = m.mhusers_id and u.userid=m.mhusers_id and role in ('SM','RM','DD','SD') and c.deleteflag=0 and m.deleteflag=0 and catgid in (select catgid from callreport_catg where deleteflag=0) order by m.fullname ");
	   
				
				

		}catch(Exception e){System.out.println(e); }

		SaveMsg("Accessed Call Activity Reports Page");

%>

	<script src="../../../Accuick3/Candidate/js/tokenize2.min.js"></script>
	<link rel="stylesheet" href="../../../Accuick3/Candidate/js/tokenize2.css">
	
	<script src="../bs4/custom/js/goToHome.js?v=344"></script>
<style>
    ::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 11px;
    }.ui-datepicker-trigger img {
		width: 20px;
		height: 20px;
	}
	.ui-datepicker-trigger.btn {
		box-shadow: none !important;
		position: relative;
		left: -39px;
		top: -2px;
	}
	#myForm .form-control{
		max-width: 175px !important;
	}
	.datesDivs{
		display: none;
	}
	.form-inline label {
		display: inline-block !important;
	}.modal-body {
    	min-height: 175px;
	}
	.toast{
		bottom: 20px;
		position: absolute;
		right: 25px;
		color: white;
		width: 300px;
		font-size: 16px;
		border-radius: 6px;
		background-color: #f89406;
		font-weight: 400;
		text-align: center;
		z-index: 9999;
	}
	.toast svg{
		width: 25px !important;
		height: 21px;
		padding-right: 5px;
		color:#ffffff;
		padding-top: 5px;
	}
	.toast-body{
		padding:8px;
	}
    iframe{
        border: 0;
        width: 100%;
    }
    #modalIframe{
        height: calc(100vh - 175px);
	}
	table button{
		font-size: 11px !important;
	}
	.close{
		font-size: 17px;
		color: red;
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
    #accuickHomeBtn, #noHomeBtn, #dropBtn{
        display:none;
    }
</style>
<script language='JavaScript'>
    
    $(document).ready(function(){
		
		if('<%=filter%>' != 'null' && '<%=filter%>' != null){
            $( "#accmngr" ).val( '<%=filter%>' );
        }

		if('<%=date%>' != null){
            $( "#date" ).val( '<%=date%>' );
			if( '<%=date%>' == 'btwDates' ){
				$('.datesDivs').show();
				$("#fromDate").prop('required',true);
				$("#toDate").prop('required',true);
				$( "#fromDate" ).val( '<%=fromDate%>' );
				$( "#toDate" ).val( '<%=toDate%>' );
			} else {
				$('.datesDivs').hide();
				$("#fromDate").prop('required',false);
				$("#toDate").prop('required',false);
			}
        }
		$('#date').on('change', function() {
			if( this.value == 'btwDates' ){
				$('.datesDivs').show();
				$("#fromDate").prop('required',true);
				$("#toDate").prop('required',true);
				let todayDate = new Date();
				let dd = String(todayDate.getDate()).padStart(2, '0');
				let dd1 = String(todayDate.getDate() - 1).padStart(2, '0');
				let mm = String(todayDate.getMonth() + 1).padStart(2, '0');
				let yyyy = todayDate.getFullYear();

				let today = mm + '-' + dd + '-' + yyyy;
				let yesterday = mm + '-' + dd1 + '-' + yyyy;
				$( "#fromDate" ).val(yesterday);
				$( "#toDate" ).val(today);
			} else {
				$('.datesDivs').hide();
				$("#fromDate").prop('required',false);
				$("#toDate").prop('required',false);
				$( "#fromDate" ).val('');
				$( "#toDate" ).val('');
			}
		});
		
		
        $( ".date" ).datepicker({
            changeMonth: true,
            changeYear: true,
            dateFormat: 'mm-dd-yy',
            showAnim: 'slideDown',
            yearRange: '-10:+0',
            maxDate: new Date(),
            showOn: "both",
            buttonImage: "../bs4/fontawesome/svgs/regular/calendar-alt.svg",
            onChangeMonthYear:function(y, m, i){                                
                var d = i.selectedDay;
                $(this).datepicker('setDate', new Date(y, m-1, d));
            }
        });
		$('.ui-datepicker-trigger').addClass('btn');

		$.getJSON('../../../Accuick3/Candidate/getRecruiters.jsp', function (data) {
			var tostring = JSON.stringify(data);
			var tojson = JSON.parse(tostring);
			for (let k = 0; k < tojson.length; k++) {
				let element = `<option value="` + tojson[k].value + `">` + tojson[k].tag + `</option>`;
				$('#sourcedby').append(element);
				$('#recipeints').append(element);
			}
			$('#sourcedby').tokenize2({
				tokensMaxItems: 1
			});
			$('#recipeints').tokenize2({
				tokensAllowCustom:false
			});
		});
		if($('#myTable tbody tr').length){
			$('.downloadExcel').show();
		} else{
            $('.downloadExcel').hide();
        }
    });
	function sendEmail(){
	
		if($('#recipeints').val() == ''){
			$('.rectoast').toast({delay: 3000});
			$('.rectoast').toast('show');
			$('#recipeints').parent().find('input').focus();
			return false
		}
		$.ajax({
			type: "POST",
			url: "SendMail.jsp",
			data : {
				recipeints : $('#recipeints').val().join(),
				table : $('#reports').html()
			}
		}).done(function(msg) {
			if(msg.trim() == 'Success'){
				$('.modal').modal('hide');
				$('.emailtoast').toast({delay: 3000});
				$('.emailtoast').toast('show');				
			}
		});
	}
	function openTotalBound(name,phone, ext, date, type){
        $('#modalIframe').attr('src', 'call_activity_report_detailed.jsp?name='+name+'&phone='+phone+'&ext='+ext+'&date='+date+'&type='+type);
        $('#popUp').modal('show');
	}
	function openTotalConts(name,phone, ext, date, connect){
        $('#modalIframe').attr('src', 'call_activity_report_detailed.jsp?name='+name+'&phone='+phone+'&ext='+ext+'&date='+date+'&connect='+connect);
        $('#popUp').modal('show');
	}
	function openTotalCalls(name,phone, ext, date){
        $('#modalIframe').attr('src', 'call_activity_report_detailed.jsp?name='+name+'&phone='+phone+'&ext='+ext+'&date='+date);
        $('#popUp').modal('show');
	}
    function downloadExcel(type, fn, dl) {
		let bodyJson = [];
		let headArray = ['Name', 'First OutBound', 'Last OutBound', 'Total OutBound', 'Total Calls', 'First Connected', 'Last Connected', 'Total Connects', 'Total Calls Duration'];
		// let tableHeadRows = $('#myTable thead tr:nth-child(2)');
		let tableRows = $('#myTable tbody tr');


		for (let k = 0; k < tableRows.length; k++) {
			bodyJson.push({
				'Name' : tableRows.eq(k).find('td').eq(0).text(),
				'First OutBound' : tableRows.eq(k).find('td').eq(1).text(),
				'Last OutBound' : tableRows.eq(k).find('td').eq(2).text(),
				'Total OutBound' : Number(tableRows.eq(k).find('td').eq(3).text()),
				'Total Calls' : Number(tableRows.eq(k).find('td').eq(4).text()),
				'First Connected' : tableRows.eq(k).find('td').eq(5).text(),
				'Last Connected' : tableRows.eq(k).find('td').eq(6).text(),
				'Total Connects' : Number(tableRows.eq(k).find('td').eq(7).text()),
				'Total Calls Duration' : tableRows.eq(k).find('td').eq(8).text(),
			});
		}
		let tempName = ($( "#accmngr").val()) ? $( "#accmngr").val() : 'All'

		let sheetName = 'Sales Activity report - Summary ' + tempName;
		var ws = XLSX.utils.json_to_sheet(
			bodyJson
		);

		var wb = XLSX.utils.book_new();
		XLSX.utils.book_append_sheet(wb, ws, $( "#recr option:selected" ).text());

		var wbout = XLSX.write(wb, {bookType:'xlsx', type:'array'});
		saveAs(new Blob([wbout],{type:"application/octet-stream"}), sheetName +".xlsx");
		
		// return dl ?
		// 	XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
		// 	XLSX.writeFile(wb, fn || (sheetName +'.' + (type || 'xlsx')));

    }
</script>

<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Call Activity Report 
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-5 py-3'>
	<input type=hidden name='comptemp' id='comptemp' >
    <form id='myForm' name='myForm'>
		<input type=hidden name='compid' id='compid' >
		<input type=hidden name='action' id='action' value='Search'>
		<div class="row mx-auto mt-2 mb-3 text-center">
			<div class="col pr-0">
				<div class="d-flex justify-content-center">
					<label for="date" class="my-0 mr-1" style="padding-top: 5px;">Select AccountManager:</label>
					<select type="text" id="accmngr" name="accmngr" class="form-control form-control-sm mr-3" >
						<option value='' selected>ALL</option>
						<%
						
							rs1= ptst1.executeQuery();
							while(rs1.next()){
								out.println("<option value="+rs1.getString(2)+">"+rs1.getString(1)+"</option>");
								userids += ","+rs1.getString(2);
								users.add(rs1.getString(3)+","+rs1.getString(1)+","+rs1.getString(2));
							}
							
						
						if(userids.indexOf(",") != -1) userids =userids.substring(1);
						//out.println(userids);
						%>
					</select>
					<label for="date" class="my-0 mr-1" style="padding-top: 5px;">Date Range :</label>
					<select  id="date" name="date" class="form-control form-control-sm mr-3"  placeholder='Select the DateRange' required>
						<option value='TD'> Today</option><option value='YD'> Yesterday</option>  <option value='TW'> This Week</option>
						<option value='LW'> Last Week</option>
						<option value='btwDates'> Between the Dates</option>
					</select>
					<span class='datesDivs form-inline'>
						<label for="fromDate" class="m-0">From:</label>
						<input type="text" id="fromDate" name="fromDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
						<label for="toDate" class="my-0 ml-1">to:</label>
						<input type="text" id="toDate" name="toDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
					</span>
					<div>
					<button type="submit" class="btn btn-info btn-sm">Get Data</button>
					</div>
				</div>
			</div>
		</div>
    </form>
	<div class="d-flex justify-content-end">
        <a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2 ml-3' onclick='downloadExcel()'>
            Export to Excel
        </a>
		<button class='btn btn-info btn-sm' data-toggle="modal" data-target="#sendEmailModal">Send Email</button>
	</div>
	<% if(action != null && action.equals("Search") ) {  %>

	<div class="row m-0">
        <div class="col-12" id='reports'>
            <table width=100% cellspacing=0 cellpadding=0 class='table table-sm' id='myTable'>
			

			<%
			
			Calendar cal = Calendar.getInstance();
		    cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
			DateFormat df = new SimpleDateFormat("MM/dd");
			DateFormat df1 = new SimpleDateFormat("MM-dd-yyyy");
			DateFormat year = new SimpleDateFormat("yyyy");
			DateFormat mmyear = new SimpleDateFormat("yyyy-MM");
			

			String date1="",date2="";
			String datequery="",userid="";
			if(date!=null && date.equals("TD")) { 
				datequery = " and  crdate= convert(date, GETDATE()) ";
				out.println("<thead><tr height=25px><th colspan=9>Date: "+df1.format(new Date())+"</th></tr>");
				if(filter.equals("")) userid =userids;
				else userid = filter;
				ptst2 = con.prepareStatement("select * from ringcentral_callreport where  userid in ("+userid+") "+ datequery);
				out.println(getHeader());
				out.println("</thead><tbody>");
				rs =ptst2.executeQuery();
				while(rs.next()){ 
					out.println("<tr>");
					out.println("<td>"+rs.getString("username") +" x "+ rs.getString("ext") +"</td>");
					out.println("<td>"+rs.getString("first_outbound")+"</td>");
					out.println("<td>"+rs.getString("last_outbound")+"</td>");
					out.println("<td><button onclick='openTotalBound(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"Outbound\")' class='btn btn-sm btn-link'>"+rs.getString("total_outbound")+"</button></td>");
					out.println("<td><button onclick='openTotalCalls(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\")' class='btn btn-sm btn-link'>"+rs.getString("total_calls")+"</button></td>");
					out.println("<td>"+rs.getString("first_connect")+"</td>");
					out.println("<td>"+rs.getString("last_connect")+"</td>");
					out.println("<td><button onclick='openTotalConts(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"yes\")' class='btn btn-sm btn-link'>"+rs.getString("total_connect")+"</button></td>");
					out.println("<td>"+rs.getString("total_calls_duration")+"</td></tr>");

				}
				out.println("</tbody>");
				

			}
			if(date!=null && date.equals("YD")) { 
				Calendar cal1 = Calendar.getInstance();
				cal1.add(Calendar.DATE, -1);

				datequery = " and  crdate=  DATEADD(day, -1, convert(date, GETDATE())) ";
				out.println("<thead><tr height=25px><th colspan=9>Date: "+df1.format(cal1.getTime())+"</th></tr>");
				if(filter.equals("")) userid =userids;
				else userid = filter;
				ptst2 = con.prepareStatement("select * from ringcentral_callreport where  userid in ("+userid+") "+ datequery);
				out.println(getHeader());
				out.println("</thead><tbody>");
				rs =ptst2.executeQuery();
				while(rs.next()){
					 out.println("<tr>");
						out.println("<td>"+rs.getString("username") +" x "+ rs.getString("ext") +"</td>");
						out.println("<td>"+rs.getString("first_outbound")+"</td>");
						out.println("<td>"+rs.getString("last_outbound")+"</td>");
						out.println("<td><button onclick='openTotalBound(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"Outbound\")' class='btn btn-sm btn-link'>"+rs.getString("total_outbound")+"</button></td>");
						out.println("<td><button onclick='openTotalCalls(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\")' class='btn btn-sm btn-link'>"+rs.getString("total_calls")+"</button></td>");
						out.println("<td>"+rs.getString("first_connect")+"</td>");
						out.println("<td>"+rs.getString("last_connect")+"</td>");
						out.println("<td><button onclick='openTotalConts(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"yes\")' class='btn btn-sm btn-link'>"+rs.getString("total_connect")+"</button></td>");
						out.println("<td>"+rs.getString("total_calls_duration")+"</td></tr>");
						
				}
				out.println("</tbody>");
			
			}
			if(date!=null && date.equals("TW"))  { 
				
				datequery = " and crdate >= DATEADD(wk,DATEDIFF(wk,0, GETDATE() -1 ),0) order by crdate";  

				//out.println(userids);
				if(filter.equals("")) userid =userids;
				else userid = filter;
				for(String u :userid.split(",")) {
					out.println("<thead><tr height=25px><th colspan=9>Account Manager: "+getFullname(users,u)+"</th></tr>");

					ptst2 = con.prepareStatement("select * from ringcentral_callreport where  userid in ("+u+") "+ datequery);
					out.println(getHeader1());
					out.println("</thead><tbody>");
					rs =ptst2.executeQuery();
					while(rs.next()) {
						out.println("<tr>");
						out.println("<td>"+rs.getString("crdate")  +"</td>");
						out.println("<td>"+rs.getString("first_outbound")+"</td>");
						out.println("<td>"+rs.getString("last_outbound")+"</td>");
						out.println("<td><button onclick='openTotalBound(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"Outbound\")' class='btn btn-sm btn-link'>"+rs.getString("total_outbound")+"</button></td>");
						out.println("<td><button onclick='openTotalCalls(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\")' class='btn btn-sm btn-link'>"+rs.getString("total_calls")+"</button></td>");
						out.println("<td>"+rs.getString("first_connect")+"</td>");
						out.println("<td>"+rs.getString("last_connect")+"</td>");
						out.println("<td><button onclick='openTotalConts(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"yes\")' class='btn btn-sm btn-link'>"+rs.getString("total_connect")+"</button></td>");
						out.println("<td>"+rs.getString("total_calls_duration")+"</td></tr>");
						
					}
					out.println("</tbody>");
				}
			
			}
      
			if(date!=null && date.equals("LW")) { 
				cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
				cal.add(Calendar.DAY_OF_WEEK, -7);
				date1 = df1.format(cal.getTime());
				

				cal = Calendar.getInstance();
				cal.set(Calendar.DAY_OF_WEEK, Calendar.MONDAY);
				cal.add(Calendar.DAY_OF_WEEK, -2);
				date2 = df1.format(cal.getTime());
				
				datequery =" and  CONVERT(DATE,  crdate) >= '"+date1+"' and CONVERT(DATE,  crdate) < '"+date2+"' order by crdate";
				
				if(filter.equals("")) userid =userids;
				else userid = filter;
				for(String u :userid.split(",")) {
					out.println("<thead><tr height=25px><th colspan=9><br>Account Manager: "+getFullname(users,u)+"</th></tr>");

					ptst2 = con.prepareStatement("select * from ringcentral_callreport where  userid in ("+u+") "+ datequery);
					out.println(getHeader1());
					out.println("</thead><tbody>");
					rs =ptst2.executeQuery();
					while(rs.next()) {
						out.println("<tr>");
						out.println("<td>"+rs.getString(7)  +"</td>");
						out.println("<td>"+rs.getString("first_outbound")+"</td>");
						out.println("<td>"+rs.getString("last_outbound")+"</td>");
						out.println("<td><button onclick='openTotalBound(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"Outbound\")' class='btn btn-sm btn-link'>"+rs.getString("total_outbound")+"</button></td>");
						out.println("<td><button onclick='openTotalCalls(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\")' class='btn btn-sm btn-link'>"+rs.getString("total_calls")+"</button></td>");
						out.println("<td>"+rs.getString("first_connect")+"</td>");
						out.println("<td>"+rs.getString("last_connect")+"</td>");
						out.println("<td><button onclick='openTotalConts(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"yes\")' class='btn btn-sm btn-link'>"+rs.getString("total_connect")+"</button></td>");
						out.println("<td>"+rs.getString("total_calls_duration")+"</td></tr>");
						
					}
					out.println("</tbody>");
				}
						   

			}

			if(date!=null && date.equals("btwDates")) { 
						  
							
				datequery =" and  CONVERT(DATE,  crdate) >= '"+fromDate+"' and CONVERT(DATE,  crdate) <= '"+toDate+"'";
				
				if(filter.equals("")) userid =userids;
				else userid = filter;
				for(String u :userid.split(",")) {
					out.println("<thead><tr height=25px><th colspan=9><br>Account Manager: "+getFullname(users,u)+"</th></tr>");

					ptst2 = con.prepareStatement("select * from ringcentral_callreport where  userid in ("+u+") "+ datequery +" order by crdate ");
					out.println(getHeader1());
					out.println("</thead><tbody>");
					rs =ptst2.executeQuery();
					while(rs.next()) {
						out.println("<tr>");
						out.println("<td>"+rs.getString(7)  +"</td>");
						out.println("<td>"+rs.getString("first_outbound")+"</td>");
						out.println("<td>"+rs.getString("last_outbound")+"</td>");
						out.println("<td><button onclick='openTotalBound(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"Outbound\")' class='btn btn-sm btn-link'>"+rs.getString("total_outbound")+"</button></td>");
						out.println("<td><button onclick='openTotalCalls(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\")' class='btn btn-sm btn-link'>"+rs.getString("total_calls")+"</button></td>");
						out.println("<td>"+rs.getString("first_connect")+"</td>");
						out.println("<td>"+rs.getString("last_connect")+"</td>");
						out.println("<td><button onclick='openTotalConts(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"yes\")' class='btn btn-sm btn-link'>"+rs.getString("total_connect")+"</button></td>");
						out.println("<td>"+rs.getString("total_calls_duration")+"</td></tr>");
						
						// <button onclick='openTotalBound(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"Outbound\")' class='btn btn-sm btn-link'>"+rs.getString("total_outbound")+"</button>
						// <button onclick='openTotalCalls(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\")' class='btn btn-sm btn-link'>"+rs.getString("total_calls")+"</button>
						// <button onclick='openTotalConts(\""+rs.getString("username") +" x "+ rs.getString("ext")+"\", \""+rs.getString("phone")+"\", \""+rs.getString("ext")+"\", \""+rs.getString("crdate")+"\", \"yes\")' class='btn btn-sm btn-link'>"+rs.getString("total_connect")+"</button>
					}
					out.println("</tbody>");
				}
						   

			}

			
				%>
			
		
			
			</table>
		</div>
	</div>
	<div class="modal" id="sendEmailModal">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h6 class="modal-title">Send Email</h6>
					<button type="button" class="close" data-dismiss="modal">&times;</button>
				</div>
				<div class="modal-body">
					<div class="form-group mb-2">
						<label class="mb-1" for="recipeints">To :</label>
						<select type="text" class="form-control form-control-sm tokenizeClass" id="recipeints" name="recipeints" multiple>
							<option value=''></option>
						</select>
					</div>
					
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-sm btn-success" onclick=sendEmail()>Send E-Mail</button>
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal" id="popUp">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">

            <div class="modal-header">                
                <button type="button" class="close" data-dismiss="modal">x</button>
            </div>

            <div class="modal-body">
               <iframe name="modalIframe" id="modalIframe" src=""></iframe>
            </div>

            </div>
        </div>
    </div>
    <div class="toast hide rectoast">            
        <div class="toast-body">
            <svg xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false" data-prefix="far" data-icon="times-circle" class="svg-inline--fa fa-times-circle fa-w-16" role="img" viewBox="0 0 512 512"><path fill="currentColor" d="M256 8C119 8 8 119 8 256s111 248 248 248 248-111 248-248S393 8 256 8zm0 448c-110.5 0-200-89.5-200-200S145.5 56 256 56s200 89.5 200 200-89.5 200-200 200zm101.8-262.2L295.6 256l62.2 62.2c4.7 4.7 4.7 12.3 0 17l-22.6 22.6c-4.7 4.7-12.3 4.7-17 0L256 295.6l-62.2 62.2c-4.7 4.7-12.3 4.7-17 0l-22.6-22.6c-4.7-4.7-4.7-12.3 0-17l62.2-62.2-62.2-62.2c-4.7-4.7-4.7-12.3 0-17l22.6-22.6c4.7-4.7 12.3-4.7 17 0l62.2 62.2 62.2-62.2c4.7-4.7 12.3-4.7 17 0l22.6 22.6c4.7 4.7 4.7 12.3 0 17z"></path></svg>Please enter Recipeint to Send
        </div>
    </div>
	<div class="toast hide emailtoast" style='width: 250px'>
		<div class="toast-body bg-success text-white shadow-lg">
			<span><img src="icons/tick.svg" class="upload" style='height:18px;width:18px;margin-right: 10px;'></span><span>Mail sent Successfully.</span>
		</div>
	</div>

	<%} %>

	<%!

public static String getHeader(){
		String output="";
		
		output = "<tr height=30 bgcolor=#aeaeae><th class='text' width=15% >Name</th><th class='text'>First OutBound</th><th class='text'>Last OutBound</th><th  class='text'>Total OutBound</th><th  class='text'>Total Calls</th><th  class='text'>First Connected</th><th  class='text'>Last Connected</th><th class='text'>Total Connects</th><th class='text'>Total Calls Duration</th></tr>";
		return output;

}

public static String getHeader1(){
		String output="";
		
		output = "<tr height=30 bgcolor=#aeaeae><th class='text' width=15% >Date</th><th class='text'>First OutBound</th><th class='text'>Last OutBound</th><th  class='text'>Total OutBound</th><th  class='text'>Total Calls</th><th  class='text'>First Connected</th><th  class='text'>Last Connected</th><th class='text'>Total Connects</th><th class='text'>Total Calls Duration</th></tr>";
		return output;

}

	public String getMonthQuery(int mon){
		String value="";
		try{
				DateFormat mm = new SimpleDateFormat("MM");
				DateFormat yy = new SimpleDateFormat("yyyy");
				Calendar cal = Calendar.getInstance();
				cal.add(Calendar.MONTH, -mon);
				value = " Month(dateenter) = "+mm.format(cal.getTime()) + " and Year(dateenter) ="+yy.format(cal.getTime());

			}catch(Exception e){System.out.println(e); }
		return value;
	}

	public String getMonth(int mon){
		String value="";
		try{
				DateFormat mmyy = new SimpleDateFormat("MMM-YY");
				Calendar cal = Calendar.getInstance();
				cal.add(Calendar.MONTH, -mon);
				value = mmyy.format(cal.getTime());
			}catch(Exception e){System.out.println(e); }
		return value;
	}
	public String getFilter(String filter){
		String value="";
			if(filter.equals("AM")) value ="AccountManager";
			if(filter.equals("CM")) value ="Company";
			if(filter.equals("LO")) value="Lcoation";
			if(filter.equals("DI")) value="Division";
			if(filter.equals("CT")) value="Categeory";

		return value;
	}
public String getFullname(ArrayList<String> users, String userid){
	String value="";
	if(userid != null && !userid.equals("null") && !userid.equals("")) {
		for(String u : users ){
			if(u.split(",")[2].toLowerCase().equals(userid.toLowerCase())) { value = u.split(",")[1].trim(); break; }
		}
	}
	if(value.equals("")) value=userid;
	return value;
}

public String getCatg(PreparedStatement ptst3, String compid) {

			String value="";
			ResultSet rs =null;
							try{
								ptst3.setString(1,compid);
								rs =ptst3.executeQuery();
								if(rs.next()) value =rs.getString(1);
							}catch(Exception e){System.out.println(e); }
			return value;
}

public String getCompany(PreparedStatement ptst2, String compid) {

			String value="";
			ResultSet rs =null;
							try{
								ptst2.setString(1,compid);
								rs =ptst2.executeQuery();
								if(rs.next()) value =rs.getString(1);
							}catch(Exception e){System.out.println(e); }
			return value;
}
	%>

