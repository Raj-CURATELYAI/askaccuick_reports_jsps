<%@ page import="java.util.*,java.sql.*,java.io.*,java.net.*,java.util.Date,java.util.regex.Pattern,java.util.regex.*,java.text.*,Accuick.*" %>
<%@include file="../status.jsp" %> 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="X-UA-Compatible" content="ie=edge">
<title>Submissions Source</title>
<link rel="stylesheet" href="../bs4/css/bootstrap.min.css">
<script src="../bs4/jquery.min.js"></script>
<script src="../bs4/js/bootstrap.bundle.min.js"></script>

<link rel="stylesheet" href="../bs4/jquery-ui/jquery-ui.min.css">
<script src="../bs4/jquery-ui/jquery-ui.min.js"></script>
<script src="../bs4/plugin/tokenize2.min.js"></script>
<link rel="stylesheet" href="../bs4/plugin/tokenize2.css">

<script src="../bs4/custom/js/goToHome.js?v=344"></script>

<style>
	::-webkit-scrollbar{width:10px;height:10px}::-webkit-scrollbar-thumb{border:3px solid rgba(0,0,0,0);background-color:#9DAABF;background-clip:padding-box;border-radius:80px}::-webkit-scrollbar-thumb:hover{background-color:#27303E}*{scrollbar-color: light;scrollbar-width: thin}
    body {
        font-family: Verdana,Arial,Helvetica,sans-serif!important;
        font-size: 11px;
    }
	.noresultTr{
		display: none;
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
    #popUp .modal-body{
        min-height: calc(100vh - 200px);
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
	#tableData{
		max-width: 350px;
    	margin: auto;
	}
	#tableData th, #tableData td:first-child {
		white-space: nowrap;
		position: sticky;
		top: 0;
		left: 0;
		font-weight: bold;
	}
	#tableData th:first-child {
		white-space: nowrap;
	}
	#tableData th, #tableData td{
		background-color: white;
		min-width: 100px;
	}
	#myTable tbody tr:hover td, #myTable tbody tr.bgtr td{
		/* background-color: #e6EEEE !important; */
		background-color: #F7F9FB !important;
	}
	tr:last-child td{
		border-bottom: 1px solid #dee2e6;
	}
	tr td:nth-child(2){
		color: #007bff;
	}
	tr td:nth-child(2):hover{
		text-decoration: underline;
		cursor: pointer;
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
<script>
	$(document).ready(function(){
		if($('#mainTable tbody tr').length == 1){
			$('.noresultTr').show()
		}
		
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

		$('#recruiter').tokenize2({
			dropdownMaxItems: 30
		});
		$('#recruiter').on('tokenize:select', function(container){
			$(this).tokenize2().trigger('tokenize:search', [$(this).tokenize2().input.val()]);
		});
		var allToken = true;
		$('#recruiter').on('tokenize:tokens:add', function(e, value){
			if(((value == 'All') && allToken) || ($('#recruiter').val().includes('All') && value != 'All')){
				allToken = false;
				$('#recruiter').tokenize2().trigger('tokenize:clear')
				$('#recruiter').tokenize2().trigger('tokenize:tokens:add', ['All', 'All', true]);
				if( value != 'All'){
					$('#errorMsg').html('To select Recruiters individually, please remove All')
					$('.errorToast').toast({delay: 3500});
					$('.errorToast').toast('show');
				}
			} else{
				allToken = true;
			}			
		});
		$('#modalIframe').on("load", function() {
			$('#modalIframe').show();
			$('#modalSpin').hide();
		});
	})
	function getData() {
		if($('#recruiter').val() == ''){
			$('#errorMsg').html('Please select Recruiter')
			$('.errorToast').toast({delay: 3000});
			$('.errorToast').toast('show');
			$('#recruiter').parent().find('input').focus();
			return false
		}
		else if($('#fromDate').val() == ''){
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
		
		$('#tableData tbody').html('<div class="spinner-border text-info"></div>');
		let recruiter = [];
		if($('#recruiter').val() == 'All' ){
			$("#recruiter option").each(function(){
				recruiter.push($(this).val());
			})
			recruiter.shift();
		} else{
			recruiter.push($('#recruiter').val())
		}
		
		$.ajax({
			type: "POST",
			url: "submission_source_summary.jsp",
			data : {
				recr: recruiter.join(),
				date1: $('#fromDate').val(),
				date2 :$('#toDate').val()
			}
		}).done(function(resp) {
			$('#tableData tbody').html(resp);
			$('#myTable tbody').on('click', 'tr', function () {
				$('#myTable tbody tr').removeClass('bgtr');
				$(this).addClass('bgtr');
			});
			$('#tableData tr td:nth-child(2)').on('click', function(){
				$('#modalIframe').hide();
				$('#modalSpin').show();
				let subText = $(this).parent().find('td:first').text();
				$('.modal-title').text(subText);
				$('#modalIframe').attr('src', 'submission_source_detailed.jsp?query='+$(this).attr('data-query')+'&source='+subText);
				$('#popUp').modal('show');
			});
		});

	}
</script>
<%
	DataBase db = DataBase.getInstance();
	Connection con= null;
	PreparedStatement ptst = null;
	ResultSet rs =null;

	try{
		con = db.getConnection();
		
		ptst = con.prepareStatement("select mhusers_id,fullname from mhusers where deleteflag=0 order by fullname");
	}catch(Exception e){System.out.println(e); }
%>
<body>
    <div id="mainHead" class="row">
        <div class="col-12 text-center">Submissions Source
            <a href='javascript:void(0)' target='AccuickHome' id='accuickHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <a href='../Home1.jsp' target='AccuickHome' id='noHomeBtn' class='btn btn-sm btn-link text-white float-right py-0'>Home</a>
            <button type="button" id='dropBtn' class="btn btn-sm text-white border-white dropdown-toggle float-right py-0" data-toggle="dropdown">Open Tabs</button>
            <div id="linksDrop" class="dropdown-menu"></div>
		</div>
    </div>
	<div class='container-fluid px-5 py-3'>
	<input type=hidden name='comptemp' id='comptemp' >
    <form id='myForm' name='myForm'>
	<div class="row mx-auto mt-2 mb-3">
		<div class="col pr-0 " id='recrsList'>
			<div class="form-group">
				<label for="recruiter" class="my-0 mr-1" style="padding-top: 5px;">Select Recruiter:</label>
				<select type="text" id="recruiter" name="recruiter" class="form-control form-control-sm mr-3" multiple>	
				<option value='All'>All</option>
				<%
					rs = ptst.executeQuery();
					while(rs.next()) out.println("<option value='"+rs.getString(1).toLowerCase()+"'>"+rs.getString(2).replaceAll(","," ")+"</option>");
				%>
				</select>
			</div>
		</div>
		<div class="col pr-0">
			<div class="form-group">
				<label for="fromDate" class="m-0">From:</label>
				<div class='d-flex'>
					<input type="text" id="fromDate" name="fromDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
				</div>
			</div>
		</div>
		<div class="col pr-0">
			<div class="form-group">
				<label for="toDate" class="my-0 ml-1">to:</label>
				<div class=' d-flex'>
					<input type="text" id="toDate" name="toDate" placeholder="mm-dd-yyyy" class="form-control form-control-sm date"  >
				</div>
			</div>
		</div>
		<div class="col pr-0">
			<div class="form-group">
				<label class="my-0 ml-1 w-100 pt-1">&nbsp;</label>
				<button type="button" class="btn btn-info btn-sm" onclick='getData()'>Get Data</button>
			</div>
		</div>
	</div>
	<div>
		<table class='table table-sm' id='tableData'>
			<tbody>
			</tbody>
		</table>
	</div>

    <div class="toast hide errorToast">            
        <div class="toast-body">
			<svg xmlns="http://www.w3.org/2000/svg" aria-hidden="true" focusable="false" data-prefix="far" data-icon="times-circle" class="svg-inline--fa fa-times-circle fa-w-16" role="img" viewBox="0 0 512 512"><path fill="currentColor" d="M256 8C119 8 8 119 8 256s111 248 248 248 248-111 248-248S393 8 256 8zm0 448c-110.5 0-200-89.5-200-200S145.5 56 256 56s200 89.5 200 200-89.5 200-200 200zm101.8-262.2L295.6 256l62.2 62.2c4.7 4.7 4.7 12.3 0 17l-22.6 22.6c-4.7 4.7-12.3 4.7-17 0L256 295.6l-62.2 62.2c-4.7 4.7-12.3 4.7-17 0l-22.6-22.6c-4.7-4.7-4.7-12.3 0-17l62.2-62.2-62.2-62.2c-4.7-4.7-4.7-12.3 0-17l22.6-22.6c4.7-4.7 12.3-4.7 17 0l62.2 62.2 62.2-62.2c4.7-4.7 12.3-4.7 17 0l22.6 22.6c4.7 4.7 4.7 12.3 0 17z"></path></svg>
			<span id='errorMsg'></span>
        </div>
    </div>
	<div class="modal" id="popUp">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
				<div class="modal-header">
					<h4 class="modal-title"></h4>                
					<button type="button" class="close" data-dismiss="modal">x</button>
				</div>

				<div class="modal-body">
					<div class="spinner-border text-info" id='modalSpin'></div>
					<iframe name="modalIframe" id="modalIframe" src=""></iframe>
				</div>
            </div>
        </div>
    </div>
</body>
</html>