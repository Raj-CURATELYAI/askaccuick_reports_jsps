<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<title> Recruiter Activity Report </title>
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
	String Userid = (String) session.getAttribute("Userid");
	//if(Username == null || Username.equals("null")) response.sendRedirect("../Login.htm");

	String role = (String) session.getAttribute("role");

	if(Userid.equals("2610")) { Userid="62"; role="VP" ; } 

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

    
%>

	<script src="../../../Accuick3/Candidate/js/tokenize2.min.js"></script>
	<link rel="stylesheet" href="../../../Accuick3/Candidate/js/tokenize2.css">
	
	<link rel="stylesheet" href="../Sorter/themes/blue/style.css?v=1" type="text/css" id="" media="print, projection, screen" />
	<script type="text/javascript" src="../Sorter/jquery.tablesorter.js"></script>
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
		top: -5px;
	}
	#fromDate, #toDate{
		min-width: 95%;
	}
	#myForm .form-control{
		/* max-width: 175px !important; */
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
	.spinner-border {
		position: absolute;
		top: 50%;
		left: 50%;
	}
	#resBody{
		max-width: 95%;
    	margin: auto;
	}
	.downloadExcel{
		display: none;
	}
	th, td:first-child {
		white-space: nowrap;
		position: sticky;
		top: 0;
		left: 0;
	}
	th:first-child {
		white-space: nowrap;
	}
	#myTable th, #myTable td{
		background-color: white;
		min-width: 100px;
	}
	#vpsList,#recrsList,#rolesList{
		display: none;
	}
	.datesDivs,.vpsList,.recrsList,.rolesList{
		display: none;
	}
	#vpsList .spinner-border,#recrsList .spinner-border{
		display: none;
		position: absolute;
    	top: 21px;
	}
	#myTable tbody tr:hover td, #myTable tbody tr.bgtr td{
		background-color: #F7F9FB !important;
	}
	.col{
		max-width: 20% !important;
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
<script language='JavaScript'>
    // alert('<%=role%>') "R"
    $(document).ready(function(){
		// #vpsList,#recrsList,#rolesList
		$("#role").val("<%=role%>");
		if('<%=role%>' == 'R'){
			$('.recrList').hide();
			$('#recrsList').show();
			$('#recrsList .spinner-border').show();
			$.ajax({
				type: "POST",
				url: "recr_activity_report_role.jsp",
				data : {
					userid: '<%=Userid%>',
					action: 'onlyRecruiter'
				}
			}).done(function(resp) {
				$('#recruiter').append(resp);
				$('#recrsList .spinner-border').hide();
				$('.recrList').show();
			});
		}
		else if('<%=role%>' == 'VP'){
			$('#vpsList,#vpsList .spinner-border').show();			
			$.ajax({
				type: "POST",
				url: "recr_activity_report_role.jsp",
				data : {
					role: $('#role').val(),
					action: 'role'
				}
			}).done(function(resp) {
				$('#role_user').html('<option value=""></option>');
				$('#role_user').append(resp);
				$('#vpsList .spinner-border').hide();
				$('.roleList').show();
				let Username = '<%=Username%>';
				let matchingValue = $('#role_user option').filter(function () { 
					return this.value.toLowerCase() === Username.toLowerCase(); 
				} ).attr('value');    
				$('#role_user').val(matchingValue);
				$('#recrsList,#recrsList .spinner-border').show();
				$.ajax({
					type: "POST",
					url: "recr_activity_report_role.jsp",
					data : {
						role: $('#role').val(),
						role_user: $('#role_user').val(),
						action: 'recruiter'
					}
				}).done(function(resp) {
					$('#recruiter').html('<option value="All">All</option>');
					$('#recruiter').append(resp);
					$('#recrsList .spinner-border').hide();
					$('.recrList').show();
				});
			});
			$('#rolesList').show();
		}else if('<%=Username%>' == 'Mvali'){
			$('#rolesList').show();
		}
		else if('<%=role%>' == 'D' || '<%=role%>' == 'M' || '<%=role%>' == 'TL'){
			// $('#vpsList,#recrsList,#rolesList').show();
			$.ajax({
				type: "POST",
				url: "gross_report_role.jsp",
				data : {
					role: $('#role').val(),
					action: 'role'
				}
			}).done(function(resp) {
				$('#role_user').html('<option value=""></option>');
				$('#role_user').append(resp);
				// $('#vpsList').show();
				let Username = '<%=Username%>';
				let matchingValue = $('#role_user option').filter(function () { 
					return this.value.toLowerCase() === Username.toLowerCase(); 
				} ).attr('value');    
				$('#role_user').val(matchingValue);
				$.ajax({
					type: "POST",
					url: "recr_activity_report_role.jsp",
					data : {
						role: $('#role').val(),
						role_user: $('#role_user').val(),
						action: 'recruiter'
					}
				}).done(function(resp) {
					$('#recruiter').html('<option value="All">All</option>');
					$('#recruiter').append(resp);
					$('#recrsList').show();
				});
			});
		} else {
			$('#rolesList').show();
		}

		if('<%=date%>' != null){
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

		$('#role').on('change', function() {
			$('.roleList,.recrList').hide();
			if($('#role').val() != ''){
				$('#vpsList,#vpsList .spinner-border').show();
				$.ajax({
					type: "POST",
					url: "recr_activity_report_role.jsp",
					data : {
						role: $('#role').val(),
						action: 'role'
					}
				}).done(function(resp) {
					$('#role_user').html('<option value=""></option>');
					$('#role_user').append(resp);
					$('#vpsList .spinner-border').hide();
					$('.roleList').show();
				});
			}
		});
		$('#role_user').on('change', function() {
			$('.recrList').hide();
			if($('#role_user').val() != ''){
				$('#recrsList,#recrsList .spinner-border').show();
				$.ajax({
					type: "POST",
					url: "recr_activity_report_role.jsp",
					data : {
						role: $('#role').val(),
						role_user: $('#role_user').val(),
						action: 'recruiter'
					}
				}).done(function(resp) {
					$('#recruiter').html('<option value="All">All</option>');
					$('#recruiter').append(resp);
					$('#recrsList .spinner-border').hide();
					$('.recrList').show();
				});
			}
		});
        
    });
	function getData(){	

		if($('#role').val() == ''){
			$('#errorMsg').html('Please select Role')
			$('.errorToast').toast({delay: 3000});
			$('.errorToast').toast('show');
			return false
		}
		if($('#role_user').val() == ''){
			$('#errorMsg').html('Please select User')
			$('.errorToast').toast({delay: 3000});
			$('.errorToast').toast('show');
			return false
		}
		else if($('#recruiter').val() == ''){
			$('#errorMsg').html('Please select Recruiter')
			$('.errorToast').toast({delay: 3000});
			$('.errorToast').toast('show');
			return false
		}
		else if($('#date').val() == ''){
			$('#errorMsg').html('Please select Date')
			$('.errorToast').toast({delay: 3000});
			$('.errorToast').toast('show');
			return false
		} 
		else if($('#date').val() == 'btwDates'){
			if($('#fromDate').val() == ''){
				$('#errorMsg').html('Please select From Date')
				$('.errorToast').toast({delay: 3000});
				$('.errorToast').toast('show');
				$('#fromDate').parent().find('input').focus();
				return false
			}
			else if($('#toDate').val() == ''){
				$('#errorMsg').html('Please select To Date')
				$('.errorToast').toast({delay: 3000});
				$('.errorToast').toast('show');
				$('#toDate').parent().find('input').focus();
				return false
			}
		}
		let recruiter = [];
		if($('#recruiter').val() == 'All' ){
			$("#recruiter option").each(function(){
				recruiter.push($(this).val());
			})
			recruiter.shift();
			if($('#role_user option:selected').data('id')) {
				recruiter.push($('#role_user option:selected').data('id'));
			}
			// let Username = '<%=Username%>';
			// if($('#role_user').val().toLowerCase() === Username.toLowerCase()){
			// 	recruiter.push('<%=Userid%>');
			// }
		} else{
			recruiter.push($('#recruiter').val())
		}
		$('.downloadExcel').hide();
		$('#resBody').html('<div class="spinner-border text-info"></div>');
		
		$.ajax({
			type: "POST",
			url: "recr_activity_report_role.jsp",
			data : {
				role: $('#role').val(),
				role_user: $('#role_user').val(),
				action: 'callreport',
				userid: recruiter.join(),
				date : $('#date').val(),
				fromDate: $('#fromDate').val(),
				toDate :$('#toDate').val()
			}
		}).done(function(resp) {
			$('#resBody').html(resp);
			$('.downloadExcel').show();
			$("#myTable").tablesorter();
			$('#myTable tbody').on('click', 'tr', function () {
				$('#myTable tbody tr').removeClass('bgtr');
				$(this).addClass('bgtr');
			});
			$('#excelTable tbody').html('');
			for (let g = 0; g < $('#myTable tbody tr').length; g++) {
				let ele = `<tr>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(1)').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(2) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(3) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(4) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(5) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(6) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(7) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(8) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(9) button').text()+`</td>
					<td>`+$('#myTable tbody tr').eq(g).find('td:nth-child(10) button').text()+`</td>
				</tr>`;
				$('#excelTable tbody').append(ele);
			}
		});

		let action = '';
		// getParam
		// date
		// accmngr
		// action
		// fromDate
		// toDate
		// window.location.href = 'call_activity_report_india.jsp?a';
	}
	function openTotal(userid,status, name, date){
        $('#modalIframe').attr('src', 'recr_activity_report_detailed.jsp?userid='+userid+'&date='+date+'&status='+status+'&name='+name);
        $('#popUp').modal('show');
	}
    function downloadExcel(type, fn, dl) {
			
		let sheetName = $( "#role_user option:selected" ).text() + $('#datesSele').text();

		var elt = document.getElementById('excelTable');
		var wb = XLSX.utils.table_to_book(elt, { sheet: "Sheet JS", raw : true });
		
		return dl ?
			XLSX.write(wb, { bookType: type, bookSST: true, type: 'base64' }) :
			XLSX.writeFile(wb, fn || (sheetName +'.' + (type || 'xlsx')));

    }
</script>

<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Recruiter Activity Report 
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
    <div class='container-fluid px-5 py-3'>
	<input type=hidden name='comptemp' id='comptemp' >
    <form id='myForm' name='myForm'>
		<%-- <input type=hidden name='compid' id='compid' > --%>
		<input type=hidden name='action' id='action' value='Search'>
		<div class="row mx-auto mt-2 mb-3">
			<div class="col pr-0" id='rolesList'>
				<div class="form-group">
					<label for="role" class="my-0 mr-1" style="padding-top: 5px;">Select Role:</label>
					<select type="text" id="role" name="role" class="form-control form-control-sm mr-3" >
						<option value='' >Select Role</option>
						<option value='VP' >Vice President</option>
						<option value='D' >Director</option>
						<option value='M' >Manager</option>
						<option value='TL' >TeamLead</option>						
					</select>
				</div>
			</div>
			<div class="col pr-0" id='vpsList'>
				<div class="spinner-border text-info"></div>
				<div class="form-group roleList">
					<label for="role_user" class="my-0 mr-1" style="padding-top: 5px;">Select User:</label>
					<select type="text" id="role_user" name="role_user" class="form-control form-control-sm mr-3" >					
					</select>
				</div>
			</div>
			<div class="col pr-0 " id='recrsList'>
				<div class="spinner-border text-info"></div>
				<div class="form-group recrList">
					<label for="recruiter" class="my-0 mr-1" style="padding-top: 5px;">Select Recruiter:</label>
					<select type="text" id="recruiter" name="recruiter" class="form-control form-control-sm mr-3" >					
					</select>
				</div>
			</div>
			<div class="col pr-0">
				<div class="form-group">
					<label for="date" class="my-0 mr-1" style="padding-top: 5px;">Date Range :</label>
					<select  id="date" name="date" class="form-control form-control-sm mr-3"  placeholder='Select the DateRange' required>
						<option value='TD' selected> Today</option>
						<option value='YD'> Yesterday</option>  
						<option value='TW'> This Week</option>
						<option value='LW'> Last Week</option>
						<option value='btwDates'> Between the Dates</option>
					</select>
				</div>
			</div>
			<div class="col pr-0 datesDivs">
				<div class="form-group">
					<label for="fromDate" class="m-0">From:</label>
					<div class='d-flex'>
						<input type="text" id="fromDate" name="fromDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
					</div>
				</div>
			</div>
			<div class="col pr-0 datesDivs">
				<div class="form-group">
					<label for="toDate" class="my-0 ml-1">to:</label>
					<div class=' d-flex'>
						<input type="text" id="toDate" name="toDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
					</div>
				</div>
			</div>
			<div class="col pr-0">
				<div class="form-group">
					<label for="toDate" class="my-0 ml-1 w-100 pt-1">&nbsp;</label>
					<button type="button" class="btn btn-info btn-sm" onclick='getData()'>Get Data</button>
					<a class='downloadExcel mr-2 btn btn-sm btn-outline-info float-right mb-2' onclick='downloadExcel()'>
						Export to Excel
					</a>
				</div>
			</div>
		</div>
    </form>
	<div id='resBody'></div>
	<table class='table table-sm d-none' id='excelTable'>
		<thead><tr><th>Name</th><th>Internal Submission</th><th>Client Submission</th><th>Forward HM</th><th>Client Reject</th><th>Interviews</th><th>Interview Backouts</th><th>Offers</th><th>Offer Fallout</th><th>Starts</th></tr></thead>
		<tbody>

		</tbody>
	</table>
	<%-- <div class="d-flex justify-content-end">
		<button class='btn btn-info btn-sm' data-toggle="modal" data-target="#sendEmailModal">Send Email</button>
	</div> --%>

    <div class="toast hide errorToast">            
        <div class="toast-body">
			<svg xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false" data-prefix="far" data-icon="times-circle" class="svg-inline--fa fa-times-circle fa-w-16" role="img" viewBox="0 0 512 512"><path fill="currentColor" d="M256 8C119 8 8 119 8 256s111 248 248 248 248-111 248-248S393 8 256 8zm0 448c-110.5 0-200-89.5-200-200S145.5 56 256 56s200 89.5 200 200-89.5 200-200 200zm101.8-262.2L295.6 256l62.2 62.2c4.7 4.7 4.7 12.3 0 17l-22.6 22.6c-4.7 4.7-12.3 4.7-17 0L256 295.6l-62.2 62.2c-4.7 4.7-12.3 4.7-17 0l-22.6-22.6c-4.7-4.7-4.7-12.3 0-17l62.2-62.2-62.2-62.2c-4.7-4.7-4.7-12.3 0-17l22.6-22.6c4.7-4.7 12.3-4.7 17 0l62.2 62.2 62.2-62.2c4.7-4.7 12.3-4.7 17 0l22.6 22.6c4.7 4.7 4.7 12.3 0 17z"></path></svg>
			<span id='errorMsg'></span>
        </div>
    </div>
	<div class="toast hide successToast" style='width: 250px'>
		<div class="toast-body bg-success text-white shadow-lg">
			<span><img src="icons/tick.svg" class="upload" style='height:18px;width:18px;margin-right: 10px;'></span><span>Mail sent Successfully.</span>
		</div>
	</div>
	<div class="modal" id="popUp">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">

            <div class="modal-header">                
                <button type="button" class="close" data-dismiss="modal">x</button>
            </div>

            <div class="modal-body pr-0">
               <iframe name="modalIframe" id="modalIframe" src=""></iframe>
            </div>

            

            </div>
        </div>
    </div>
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

